//
//  BibbleWidget.swift
//  BibbleWidget
//
//  Created by Rizky Pratama Syahrul Ramadhan on 26/09/25.
//

import WidgetKit
import SwiftUI

struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), verse: "John 3:16", text: "For God so loved the world…")
    }

    func getSnapshot(in context: Context, completion: @escaping (SimpleEntry) -> ()) {
        let prefs = UserDefaults(suiteName: "group.com.example.bibleApp")

        let verse = prefs?.string(forKey: "bible_reference")
        let text = prefs?.string(forKey: "bible_verse")
        
        let entry = SimpleEntry(date: Date(), verse: verse ?? "-", text: text ?? "-")
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<Entry>) -> ()) {
        getSnapshot(in: context) { (entry) in
            let timeline = Timeline(entries: [entry], policy: .atEnd)
            completion(timeline)
        }
    }
}

struct SimpleEntry: TimelineEntry {
    let date: Date
    let verse: String
    let text: String
}

struct BibbleWidgetEntryView: View {
    @Environment(\.widgetFamily) var family
    var entry: Provider.Entry

    var body: some View {
        switch family {
            case .accessoryRectangular:
                VStack(alignment: .leading, spacing: 2) {
                    Text(entry.text)
                        .font(.system(size: 10))
                        .fontWeight(.bold)
                        .lineLimit(3)
                    Text("- \(entry.verse)")
                        .font(.system(size: 10))
                        .lineLimit(1)
            }
            default:
                ZStack {
                    Color(red: 220/255, green: 197/255, blue: 178/255)
                        .cornerRadius(16)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("\"\(entry.text)\"")
                            .font(.system(size: 12))
                            .italic()
                            .foregroundColor(.primary)
                            .multilineTextAlignment(.leading)
                            .lineLimit(7)

                        Text("- \(entry.verse)")
                            .font(.system(size: 11))
                            .foregroundColor(.secondary)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}


struct BibbleWidget: Widget {
    let kind: String = "DailyBibleVerseWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            if #available(iOS 17.0, *) {
                BibbleWidgetEntryView(entry: entry)
                    .containerBackground(Color(red: 220/255, green: 197/255, blue: 178/255), for: .widget)
            } else {
                BibbleWidgetEntryView(entry: entry)
                    .padding()
                    .background(Color(red: 220/255, green: 197/255, blue: 178/255))
            }
        }
        .configurationDisplayName("Daily Bible Verse")
        .description("Get inspired with a daily Bible verse right on your Home Screen.")
        .supportedFamilies([.systemMedium, .accessoryRectangular])
    }
}

#Preview(as: .systemMedium) {
    BibbleWidget()
} timeline: {
    SimpleEntry(date: .now, verse: "John 3:16", text: "For God so loved the world…")
    SimpleEntry(date: .now, verse: "Psalm 23:1", text: "Each of you should use whatever gift you have received to serve others, as faithful stewards of God’s grace in its various forms.Each of you should use whatever gift you have received to serve others, as faithful stewards of God’s grace in its various forms.")
}

#Preview(as: .accessoryRectangular) {
    BibbleWidget()
} timeline: {
    SimpleEntry(date: .now, verse: "Psalm 23:1", text: "Each of you should use whatever gift you have received to serve others, as faithful stewards of God’s grace in its various forms.")
}
