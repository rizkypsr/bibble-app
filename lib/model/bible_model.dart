class Verse {
  String category;
  String verse;
  String text;

  Verse({ required this.category, required this.verse, required this.text });
}

class BibleVerse {
  final int verseNumber;
  final String text;

  BibleVerse({required this.verseNumber, required this.text});

  factory BibleVerse.fromJson(MapEntry<String, dynamic> entry) {
    return BibleVerse(
      verseNumber: int.parse(entry.key),
      text: entry.value.toString(),
    );
  }
}

class BibleChapter {
  final int chapterNumber;
  final List<BibleVerse> verses;

  BibleChapter({required this.chapterNumber, required this.verses});

  factory BibleChapter.fromJson(String chapterNum, Map<String, dynamic> data) {
    return BibleChapter(
      chapterNumber: int.parse(chapterNum),
      verses: data.entries.map((e) => BibleVerse.fromJson(e)).toList(),
    );
  }
}

class BibleBook {
  final String name;
  final List<BibleChapter> chapters;

  BibleBook({required this.name, required this.chapters});

  factory BibleBook.fromJson(String bookName, Map<String, dynamic> data) {
    return BibleBook(
      name: bookName,
      chapters: data.entries
          .map((e) => BibleChapter.fromJson(e.key, e.value))
          .toList(),
    );
  }
}
