import Flutter
import Foundation
import WidgetKit

/// "u/home_widget": puts what the widgets show in the app group, where the widget extension reads it, and draws them again.
final class UHomeWidgetHandler: NSObject {
    private let channel: FlutterMethodChannel

    init(messenger: FlutterBinaryMessenger) {
        channel = FlutterMethodChannel(name: "u/home_widget", binaryMessenger: messenger)
        super.init()
        channel.setMethodCallHandler { [weak self] call, result in self?.handle(call, result: result) }
    }

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        guard call.method == "save" else {
            result(FlutterMethodNotImplemented)
            return
        }
        guard var data = call.arguments as? [String: Any],
            let kind = data["kind"] as? String,
            let group = data["group"] as? String,
            let entries = data["entries"] as? [[String: Any]],
            let folder = FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: group),
            let defaults = UserDefaults(suiteName: group)
        else {
            result(false)
            return
        }

        var saved: [[String: Any]] = []
        for (index, entry) in entries.enumerated() {
            var item = entry
            item["image"] = nil
            if let image = entry["image"] as? FlutterStandardTypedData {
                let name = "u_widget_\(kind)_\(index).png"
                try? image.data.write(to: folder.appendingPathComponent(name))
                item["image"] = name
            }
            saved.append(item)
        }
        data["entries"] = saved
        defaults.set(try? JSONSerialization.data(withJSONObject: data), forKey: "u_widget_" + kind)
        if #available(iOS 14.0, *) { WidgetCenter.shared.reloadTimelines(ofKind: kind) }
        result(true)
    }
}
