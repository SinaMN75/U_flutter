package com.sinamn75.u.homewidget

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.appwidget.AppWidgetProviderInfo
import android.content.ComponentName
import android.content.Context
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.Paint
import android.os.Build
import android.os.Bundle
import android.view.View
import android.widget.RemoteViews
import com.sinamn75.u.R
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import org.json.JSONArray
import org.json.JSONObject
import java.io.File

private const val PREFS = "u_home_widget"

private fun imageFile(context: Context, kind: String, index: Int) = File(context.filesDir, "u_widget_${kind}_$index.png")

/** One widget of the app. The app declares a class for each: `class TodayWidget : UHomeWidgetProvider("today")`. */
abstract class UHomeWidgetProvider(val kind: String) : AppWidgetProvider() {
    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) {
        manager.updateAppWidget(ids, views(context))
    }

    fun views(context: Context): RemoteViews {
        val views = RemoteViews(context.packageName, R.layout.u_widget)
        val open = context.packageManager.getLaunchIntentForPackage(context.packageName)
        if (open != null) {
            views.setOnClickPendingIntent(R.id.u_widget, PendingIntent.getActivity(context, 0, open, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT))
        }
        // Nothing is saved before the app was opened once.
        val saved = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getString(kind, null)
        if (saved == null) {
            views.setTextViewText(R.id.u_widget_title, context.applicationInfo.loadLabel(context.packageManager))
            return views
        }

        val data = JSONObject(saved)
        val entries = data.getJSONArray("entries")
        var index = 0
        for (i in 0 until entries.length()) {
            if (entries.getJSONObject(i).getLong("from") <= System.currentTimeMillis()) index = i
        }
        if (entries.length() == 0) return views
        val entry = entries.getJSONObject(index)

        views.setInt(R.id.u_widget_background, "setColorFilter", data.getInt("background"))
        views.setInt(R.id.u_widget, "setLayoutDirection", if (data.getBoolean("rtl")) View.LAYOUT_DIRECTION_RTL else View.LAYOUT_DIRECTION_LTR)
        text(views, R.id.u_widget_label, entry.getString("label"), data.getInt("muted"))
        text(views, R.id.u_widget_title, entry.getString("title"), data.getInt("ink"))
        text(views, R.id.u_widget_text, entry.getString("text"), data.getInt("muted"))
        text(views, R.id.u_widget_action, entry.getString("action"), data.getInt("accent"))

        val image = if (entry.getBoolean("image")) BitmapFactory.decodeFile(imageFile(context, kind, index).path) else null
        views.setViewVisibility(R.id.u_widget_image, if (image == null) View.GONE else View.VISIBLE)
        if (image != null) views.setImageViewBitmap(R.id.u_widget_image, image)
        views.setViewVisibility(R.id.u_widget_words, if (entry.getString("title").isEmpty()) View.GONE else View.VISIBLE)

        val bars = entry.getJSONArray("bars")
        views.setViewVisibility(R.id.u_widget_bars, if (bars.length() == 0) View.GONE else View.VISIBLE)
        if (bars.length() > 0) views.setImageViewBitmap(R.id.u_widget_bars, drawBars(bars, data))
        return views
    }

    private fun text(views: RemoteViews, id: Int, value: String, color: Int) {
        views.setTextViewText(id, value)
        views.setTextColor(id, color)
        views.setViewVisibility(id, if (value.isEmpty()) View.GONE else View.VISIBLE)
    }

    /** RemoteViews cannot make a changing number of views with equal widths, so the steps are a picture. */
    private fun drawBars(bars: JSONArray, data: JSONObject): Bitmap {
        val bitmap = Bitmap.createBitmap(480, 28, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bitmap)
        val paint = Paint(Paint.ANTI_ALIAS_FLAG)
        val gap = 18f
        val width = (bitmap.width - gap * (bars.length() - 1)) / bars.length()
        for (i in 0 until bars.length()) {
            val place = if (data.getBoolean("rtl")) bars.length() - 1 - i else i
            val left = place * (width + gap)
            paint.color = if (bars.getBoolean(i)) data.getInt("accent") else data.getInt("off")
            canvas.drawRoundRect(left, 0f, left + width, bitmap.height.toFloat(), 14f, 14f, paint)
        }
        return bitmap
    }
}

/** "u/home_widget": saves what the widgets show and draws them again. */
class UHomeWidgetHandler(
    private val context: Context,
    messenger: BinaryMessenger,
) : MethodChannel.MethodCallHandler {
    private val channel = MethodChannel(messenger, "u/home_widget")

    init {
        channel.setMethodCallHandler(this)
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        val kind = call.argument<String>("kind") ?: ""
        when (call.method) {
            "save" -> {
                save(kind, call)
                result.success(true)
            }
            "pin" -> result.success(pin(kind))
            else -> result.notImplemented()
        }
    }

    private fun save(kind: String, call: MethodCall) {
        val data = JSONObject()
        for (name in listOf("background", "ink", "muted", "accent", "off")) data.put(name, call.argument<Number>(name)!!.toInt())
        data.put("rtl", call.argument<Boolean>("rtl"))
        val entries = JSONArray()
        call.argument<List<Map<String, Any?>>>("entries")!!.forEachIndexed { index, entry ->
            val image = entry["image"] as ByteArray?
            if (image != null) imageFile(context, kind, index).writeBytes(image)
            val item = JSONObject()
            item.put("from", entry["from"])
            for (name in listOf("label", "title", "text", "action")) item.put(name, entry[name])
            item.put("image", image != null)
            item.put("bars", JSONArray(entry["bars"] as List<*>))
            entries.put(item)
        }
        data.put("entries", entries)
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putString(kind, data.toString()).commit()

        val widget = find(kind) ?: return
        val manager = AppWidgetManager.getInstance(context)
        // The list of widgets of the phone shows the real one from Android 15 on; the system limits how often it may change.
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.VANILLA_ICE_CREAM) {
            manager.setWidgetPreview(ComponentName(context, widget.javaClass), AppWidgetProviderInfo.WIDGET_CATEGORY_HOME_SCREEN, widget.views(context))
        }
        val ids = manager.getAppWidgetIds(ComponentName(context, widget.javaClass))
        if (ids.isNotEmpty()) widget.onUpdate(context, manager, ids)
    }

    /** The class of the app that draws this kind. */
    private fun find(kind: String): UHomeWidgetProvider? {
        val manager = AppWidgetManager.getInstance(context) ?: return null
        for (info in manager.installedProviders) {
            if (info.provider.packageName != context.packageName) continue
            val widget = Class.forName(info.provider.className).getDeclaredConstructor().newInstance() as? UHomeWidgetProvider
            if (widget?.kind == kind) return widget
        }
        return null
    }

    private fun pin(kind: String): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return false
        val manager = AppWidgetManager.getInstance(context)
        val widget = find(kind)
        if (widget == null || !manager.isRequestPinAppWidgetSupported) return false
        val preview = Bundle()
        preview.putParcelable(AppWidgetManager.EXTRA_APPWIDGET_PREVIEW, widget.views(context))
        return manager.requestPinAppWidget(ComponentName(context, widget.javaClass), preview, null)
    }

    fun dispose() = channel.setMethodCallHandler(null)
}
