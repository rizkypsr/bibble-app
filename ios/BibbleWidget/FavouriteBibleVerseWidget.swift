//
//  FavouriteBibleVerseWidget.swift
//  Runner
//
//  Created by Rizky Pratama Syahrul Ramadhan on 27/09/25.
//

import WidgetKit
import SwiftUI

struct FavouriteBibleVerseEntry: TimelineEntry {
    let date: Date
    let verse: String
    let reference: String
}

struct FavouriteBibleVerseProvider: TimelineProvider {
    func placeholder(in context: Context) -> FavouriteBibleVerseEntry {
        FavouriteBibleVerseEntry(date: Date(),
                                 verse: "Your favourite verse here...",
                                 reference: "John 3:16")
    }
    
    func getSnapshot(in context: Context,
                     completion: @escaping (FavouriteBibleVerseEntry) -> Void) {
        let entry = FavouriteBibleVerseEntry(date: Date(),
                                             verse: "Your favourite verse here...",
                                             reference: "John 3:16")
        completion(entry)
    }
    
    func getTimeline(in context: Context,
                     completion: @escaping (Timeline<FavouriteBibleVerseEntry>) -> Void) {
        let userDefaults = UserDefaults(suiteName: "group.com.example.bibleApp")
        
        let verse = userDefaults?.string(forKey: "favourite_bible_verse") ?? "John 3:16"
        let reference = userDefaults?.string(forKey: "favourite_bible_reference") ?? "Your favourite verse here..."
        
        let entry = FavouriteBibleVerseEntry(date: Date(),
                                             verse: verse,
                                             reference: reference)
        
        let timeline = Timeline(entries: [entry], policy: .never)
        completion(timeline)
    }
}

struct FavouriteBibleVerseView: View {
    @Environment(\.widgetFamily) var family
    var entry: FavouriteBibleVerseEntry
    
    var body: some View {
        switch family {
        case .accessoryRectangular:
            VStack(alignment: .leading, spacing: 2) {
                Text(entry.reference)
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
                    Text("\"\(entry.reference)\"")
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

struct FavouriteBibleVerseWidget: Widget {
    let kind: String = "FavouriteBibleVerseWidget"
    
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: FavouriteBibleVerseProvider()) { entry in
            if #available(iOS 17.0, *) {
                FavouriteBibleVerseView(entry: entry)
                    .containerBackground(Color(red: 220/255, green: 197/255, blue: 178/255), for: .widget)
            } else {
                FavouriteBibleVerseView(entry: entry)
                    .padding()
                    .background(Color(red: 220/255, green: 197/255, blue: 178/255))
            }
        }
        .configurationDisplayName("Favourite Bible Verse")
        .description("Keep your favourite Bible verse pinned to your Home Screen.")
        .supportedFamilies([.systemMedium, .accessoryRectangular])
    }
}

#Preview(as: .systemMedium) {
    FavouriteBibleVerseWidget()
} timeline: {
    FavouriteBibleVerseEntry(
        date: .now,
        verse: "Philippians 4:13",
        reference: "People were bringing little children to Jesus for him to place his hands on them, but the disciples rebuked them. When Jesus saw this, he was indignant. He said to them, “Let the little children come to me, and do not hinder them, for the kingdom of God belongs to such as these. Truly I tell you, anyone who will not receive the kingdom of God like a little child will never enter it.” And he took the children in his arms, placed his hands on them and blessed them. People were bringing little children to Jesus for him to place his hands on them, but the disciples rebuked them. When Jesus saw this, he was indignant. He said to them, “Let the little children come to me, and do not hinder them, for the kingdom of God belongs to such as these. Truly I tell you, anyone who will not receive the kingdom of God like a little child will never enter it.” And he took the children in his arms, placed his hands on them and blessed them."
    )
    FavouriteBibleVerseEntry(
        date: .now,
        verse: "Psalm 23:1",
        reference: "The Lord is my shepherd…"
    )
}

#Preview(as: .accessoryRectangular) {
    FavouriteBibleVerseWidget()
} timeline: {
    FavouriteBibleVerseEntry(date: .now, verse: "John 3:16", reference: "Each of you should use whatever gift you have received to serve others, as faithful stewards of God’s grace in its various forms.")
}
