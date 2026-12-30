import SwiftUI
import WidgetKit

// The home screen widgets of an app, drawn from what UHomeWidget.save wrote in the app group. The widget extension of each app compiles
// this file; it is not part of the plugin itself. The extension only lists its widgets: `UHomeWidget(kind: "today", group: "group.…", name: "Today", wide: true)`

struct UHomeWidgetData: Decodable {
    struct Entry: Decodable {
        let from: Double
        let label: String
        let title: String
        let text: String
        let action: String
        let image: String?
        let bars: [Bool]
    }

    let rtl: Bool
    let background: Int
    let ink: Int
    let muted: Int
    let accent: Int
    let off: Int
    let entries: [Entry]
}

struct UHomeWidgetMoment: TimelineEntry {
    let date: Date
    let data: UHomeWidgetData?
    let entry: UHomeWidgetData.Entry?
    let image: UIImage?
}

struct UHomeWidgetTimeline: TimelineProvider {
    let kind: String
    let group: String

    private func moments() -> [UHomeWidgetMoment] {
        guard let saved = UserDefaults(suiteName: group)?.data(forKey: "u_widget_" + kind),
            let data = try? JSONDecoder().decode(UHomeWidgetData.self, from: saved)
        else { return [UHomeWidgetMoment(date: Date(), data: nil, entry: nil, image: nil)] }
        let folder = FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: group)
        return data.entries.map { entry in
            var image: UIImage?
            if let name = entry.image, let folder = folder { image = UIImage(contentsOfFile: folder.appendingPathComponent(name).path) }
            return UHomeWidgetMoment(date: Date(timeIntervalSince1970: entry.from / 1000), data: data, entry: entry, image: image)
        }
    }

    func placeholder(in context: Context) -> UHomeWidgetMoment { UHomeWidgetMoment(date: Date(), data: nil, entry: nil, image: nil) }

    func getSnapshot(in context: Context, completion: @escaping (UHomeWidgetMoment) -> Void) {
        let all = moments()
        completion(all.last { $0.date <= Date() } ?? all[0])
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<UHomeWidgetMoment>) -> Void) {
        completion(Timeline(entries: moments(), policy: .never))
    }
}

struct UHomeWidgetView: View {
    let moment: UHomeWidgetMoment
    let name: String

    private func color(_ value: Int?) -> Color {
        guard let value = value else { return .primary }
        return Color(red: Double(value >> 16 & 255) / 255, green: Double(value >> 8 & 255) / 255, blue: Double(value & 255) / 255)
    }

    var body: some View {
        let background = moment.data == nil ? Color(.systemBackground) : color(moment.data?.background)
        let content = words.environment(\.layoutDirection, moment.data?.rtl == true ? .rightToLeft : .leftToRight)
        if #available(iOS 17.0, *) {
            content.containerBackground(background, for: .widget)
        } else {
            content.padding(14).frame(maxWidth: .infinity, maxHeight: .infinity).background(background)
        }
    }

    private var words: some View {
        HStack(spacing: 10) {
            if let image = moment.image { Image(uiImage: image).resizable().scaledToFit().accessibilityHidden(true) }
            if moment.entry == nil || moment.entry?.title.isEmpty == false {
                VStack(alignment: .leading, spacing: 3) {
                    line(moment.entry?.label, 13, .regular, moment.data?.muted)
                    line(moment.entry?.title ?? name, 19, .bold, moment.data?.ink).lineLimit(2)
                    line(moment.entry?.text, 13, .regular, moment.data?.muted).lineLimit(2)
                    if let bars = moment.entry?.bars, !bars.isEmpty {
                        HStack(spacing: 6) {
                            ForEach(bars.indices, id: \.self) { i in Capsule().fill(color(bars[i] ? moment.data?.accent : moment.data?.off)).frame(height: 8) }
                        }.padding(.top, 6)
                    }
                    line(moment.entry?.action, 14, .bold, moment.data?.accent)
                }.frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }

    @ViewBuilder private func line(_ text: String?, _ size: CGFloat, _ weight: Font.Weight, _ value: Int?) -> some View {
        if let text = text, !text.isEmpty { Text(text).font(.system(size: size, weight: weight)).foregroundColor(color(value)).minimumScaleFactor(0.7) }
    }
}

struct UHomeWidget: Widget {
    var kind = ""
    var group = ""
    var name: LocalizedStringKey = ""
    var title = ""
    var wide = false

    init() {}

    init(kind: String, group: String, name: String, wide: Bool) {
        self.kind = kind
        self.group = group
        self.name = LocalizedStringKey(name)
        self.title = name
        self.wide = wide
    }

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: UHomeWidgetTimeline(kind: kind, group: group)) { UHomeWidgetView(moment: $0, name: title) }
            .configurationDisplayName(name)
            .supportedFamilies(wide ? [.systemMedium] : [.systemSmall])
    }
}
