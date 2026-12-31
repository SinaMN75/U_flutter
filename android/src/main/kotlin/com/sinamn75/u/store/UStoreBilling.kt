package com.sinamn75.u.store

import android.app.Activity
import android.app.PendingIntent
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.ServiceConnection
import android.content.pm.PackageManager
import android.os.Bundle
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.os.Parcel
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.PluginRegistry
import java.util.concurrent.Executors

/**
 * Native side of UStoreBilling ("u/store"): buying in the Iranian app stores, which share one billing service.
 *
 * Nothing here names a store. The manifest of the store's own flavor does, with the meta-data `u.store.package` and `u.store.action`
 * and the permission of that store, so the other editions of the app carry no payment of it.
 */
class UStoreBillingHandler(
    private val context: Context,
    messenger: BinaryMessenger,
) : MethodChannel.MethodCallHandler,
    PluginRegistry.ActivityResultListener,
    ServiceConnection {
    private val channel = MethodChannel(messenger, "u/store")
    private val background = Executors.newSingleThreadExecutor()
    private val main = Handler(Looper.getMainLooper())
    private val waiting = mutableListOf<Pair<MethodCall, MethodChannel.Result>>()
    private var binding: ActivityPluginBinding? = null
    private var service: IBinder? = null
    private var buying: MethodChannel.Result? = null

    init {
        channel.setMethodCallHandler(this)
    }

    fun attach(binding: ActivityPluginBinding) {
        detach()
        this.binding = binding
        binding.addActivityResultListener(this)
    }

    fun detach() {
        binding?.removeActivityResultListener(this)
        binding = null
    }

    fun dispose() {
        detach()
        channel.setMethodCallHandler(null)
        disconnect()
        background.shutdown()
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        val connected = service
        if (connected != null && connected.isBinderAlive) {
            run(connected, call, result)
            return
        }
        waiting.add(Pair(call, result))
        if (waiting.size > 1) return
        if (connect()) {
            main.postDelayed({ if (service == null) failWaiting() }, CONNECT_MILLISECONDS)
        } else {
            failWaiting()
        }
    }

    // Connecting to the store ------------------------------------------------------------------------

    private fun connect(): Boolean {
        val settings = context.packageManager.getApplicationInfo(context.packageName, PackageManager.GET_META_DATA).metaData
        val store = settings?.getString("u.store.package") ?: return false
        val action = settings.getString("u.store.action") ?: return false
        return try {
            context.bindService(Intent(action).setPackage(store), this, Context.BIND_AUTO_CREATE)
        } catch (e: SecurityException) {
            false
        }
    }

    private fun disconnect() {
        if (service != null) context.unbindService(this)
        service = null
    }

    private fun failWaiting() {
        val failed = waiting.toList()
        waiting.clear()
        for ((_, result) in failed) result.error("notInstalled", "The store is not on this phone or is too old", null)
    }

    override fun onServiceConnected(name: ComponentName?, binder: IBinder?) {
        if (binder == null) {
            failWaiting()
            return
        }
        service = binder
        val calls = waiting.toList()
        waiting.clear()
        for ((call, result) in calls) run(binder, call, result)
    }

    override fun onServiceDisconnected(name: ComponentName?) {
        service = null
    }

    override fun onNullBinding(name: ComponentName?) {
        context.unbindService(this)
        failWaiting()
    }

    override fun onBindingDied(name: ComponentName?) {
        disconnect()
        failWaiting()
    }

    // The calls of the app ---------------------------------------------------------------------------

    private fun run(store: IBinder, call: MethodCall, result: MethodChannel.Result) {
        background.execute {
            try {
                val type = call.argument<String>("type") ?: "inapp"
                when (call.method) {
                    "products" -> {
                        val ids = Bundle()
                        ids.putStringArrayList("ITEM_ID_LIST", ArrayList(call.argument<List<String>>("ids")!!))
                        val answer = ask(store, GET_PRODUCTS, { app(it, type); it.writeInt(1); ids.writeToParcel(it, 0) }) { readBundle(it) }
                        finish(result, answer, "DETAILS_LIST")
                    }
                    "purchases" -> {
                        val answer = ask(store, GET_PURCHASES, { app(it, type); it.writeString(null) }) { readBundle(it) }
                        finish(result, answer, "INAPP_PURCHASE_DATA_LIST")
                    }
                    "consume" -> {
                        val code = ask(store, CONSUME, {
                            it.writeInt(API_VERSION)
                            it.writeString(context.packageName)
                            it.writeString(call.argument<String>("token"))
                        }) { it.readInt() }
                        main.post { if (code == OK) result.success(null) else fail(result, code) }
                    }
                    "buy" -> {
                        val answer = buyIntent(store, call.argument<String>("id")!!, type, call.argument<String>("payload"))
                        main.post { launch(answer, result) }
                    }
                    else -> main.post { result.notImplemented() }
                }
            } catch (e: Exception) {
                main.post { result.error("failed", e.toString(), null) }
            }
        }
    }

    private fun finish(result: MethodChannel.Result, answer: Bundle?, list: String) {
        val code = responseCode(answer)
        main.post {
            if (code == OK) result.success(answer?.getStringArrayList(list) ?: arrayListOf<String>()) else fail(result, code)
        }
    }

    private fun fail(result: MethodChannel.Result, code: Int) {
        if (code == CANCELLED) result.success(null) else result.error(if (code == ALREADY_OWNED) "owned" else "failed", "Response code $code", null)
    }

    /** The newest way of buying the store knows, in the order of the stores' own libraries. */
    private fun buyIntent(store: IBinder, id: String, type: String, payload: String?): Bundle? {
        val config = ask(store, GET_CONFIG, { it.writeInt(API_VERSION) }) { readBundle(it) }
        if (config?.getBoolean("INTENT_V3_SUPPORT") == true) {
            return ask(store, BUY_V3, {
                it.writeInt(API_VERSION)
                it.writeString(context.packageName)
                it.writeString(id)
                it.writeString(payload)
                it.writeInt(1)
                Bundle().writeToParcel(it, 0)
            }) { readBundle(it) }
        }
        val method = if (config?.getBoolean("INTENT_V2_SUPPORT") == true) BUY_V2 else BUY
        return ask(store, method, {
            it.writeInt(API_VERSION)
            it.writeString(context.packageName)
            it.writeString(id)
            it.writeString(type)
            it.writeString(payload)
        }) { readBundle(it) }
    }

    @Suppress("DEPRECATION")
    private fun launch(answer: Bundle?, result: MethodChannel.Result) {
        val code = responseCode(answer)
        val screen = answer?.get("BUY_INTENT")
        val activity = binding?.activity
        if (code != OK) {
            fail(result, code)
            return
        }
        if (activity == null || buying != null) {
            result.error("failed", "The app is not open or already buying", null)
            return
        }
        try {
            when (screen) {
                is PendingIntent -> activity.startIntentSenderForResult(screen.intentSender, REQUEST_BUY, Intent(), 0, 0, 0)
                is Intent -> activity.startActivityForResult(screen, REQUEST_BUY)
                else -> {
                    result.error("failed", "The store opened no payment", null)
                    return
                }
            }
            buying = result
        } catch (e: Exception) {
            result.error("failed", e.toString(), null)
        }
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != REQUEST_BUY) return false
        val result = buying ?: return true
        buying = null
        val purchase = data?.getStringExtra("INAPP_PURCHASE_DATA")
        val code = if (data?.extras == null) CANCELLED else responseCode(data.extras)
        when {
            resultCode == Activity.RESULT_OK && code == OK && purchase != null -> result.success(purchase)
            resultCode == Activity.RESULT_CANCELED && code == OK -> result.success(null)
            else -> fail(result, code)
        }
        return true
    }

    // The billing service, asked without its generated class ------------------------------------------

    private fun <T> ask(store: IBinder, method: Int, write: (Parcel) -> Unit, read: (Parcel) -> T): T {
        val data = Parcel.obtain()
        val reply = Parcel.obtain()
        try {
            data.writeInterfaceToken(store.interfaceDescriptor ?: "")
            write(data)
            store.transact(IBinder.FIRST_CALL_TRANSACTION + method, data, reply, 0)
            reply.readException()
            return read(reply)
        } finally {
            data.recycle()
            reply.recycle()
        }
    }

    private fun app(data: Parcel, type: String) {
        data.writeInt(API_VERSION)
        data.writeString(context.packageName)
        data.writeString(type)
    }

    private fun readBundle(reply: Parcel): Bundle? = if (reply.readInt() == 0) null else Bundle.CREATOR.createFromParcel(reply)

    @Suppress("DEPRECATION")
    private fun responseCode(answer: Bundle?): Int {
        if (answer == null) return FAILED
        // Some versions of the stores send the code as a long, and leave it out when all is well.
        return (answer.get("RESPONSE_CODE") as? Number)?.toInt() ?: OK
    }

    private companion object {
        const val API_VERSION = 3
        const val REQUEST_BUY = 47_301
        const val CONNECT_MILLISECONDS = 10_000L

        const val OK = 0
        const val CANCELLED = 1
        const val FAILED = 6
        const val ALREADY_OWNED = 7

        // The order of the methods in the service.
        const val GET_PRODUCTS = 1
        const val BUY = 2
        const val GET_PURCHASES = 3
        const val CONSUME = 4
        const val BUY_V2 = 5
        const val GET_CONFIG = 6
        const val BUY_V3 = 7
    }
}
