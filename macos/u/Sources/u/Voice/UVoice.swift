// Shared by ios/ and macos/: keep the two copies identical.
import AVFoundation
import Foundation
#if os(iOS)
import Flutter
#else
import FlutterMacOS
#endif

/// Native side of UVoice ("u/voice"): reads a text aloud with the voices of the system.
final class UVoiceHandler: NSObject {
    private let channel: FlutterMethodChannel
    private let synthesizer = AVSpeechSynthesizer()

    init(messenger: FlutterBinaryMessenger) {
        channel = FlutterMethodChannel(name: "u/voice", binaryMessenger: messenger)
        super.init()
        channel.setMethodCallHandler { [weak self] call, result in self?.handle(call, result: result) }
    }

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        let args = call.arguments as? [String: Any] ?? [:]
        switch call.method {
        case "speak":
            guard let voice = AVSpeechSynthesisVoice(language: args["language"] as? String ?? "") else {
                result(false)
                return
            }
            #if os(iOS)
            // Heard with the ringer off too; the music of other apps only becomes quieter.
            try? AVAudioSession.sharedInstance().setCategory(.playback, options: [.duckOthers])
            #endif
            let utterance = AVSpeechUtterance(string: args["text"] as? String ?? "")
            utterance.voice = voice
            utterance.rate = AVSpeechUtteranceDefaultSpeechRate * Float(args["rate"] as? Double ?? 1)
            synthesizer.stopSpeaking(at: .immediate)
            synthesizer.speak(utterance)
            result(true)
        case "stop":
            synthesizer.stopSpeaking(at: .immediate)
            result(nil)
        default:
            result(FlutterMethodNotImplemented)
        }
    }
}
