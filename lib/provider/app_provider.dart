import 'dart:convert';
import 'package:bible_app/model/bible_model.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constant/bible.dart';

class AppProvider extends ChangeNotifier {
  Verse? dailyVerse;

  int currentBookIndex = 0;
  int currentChapterIndex = 0;

  BibleBook? currentBook;

  //  bible page
  BibleChapter? get currentChapter {
    if (currentBook == null) return null;
    if (currentChapterIndex < currentBook!.chapters.length) {
      return currentBook!.chapters[currentChapterIndex];
    }
    return null;
  }

  Future<void> loadBook(int bookIndex, {int? chapterIndex}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('currentBookIndex', bookIndex);

    final bookName = bibleOrder.keys.elementAt(bookIndex);
    final raw = await rootBundle.loadString("assets/bible_data/$bookName.json");
    final decoded = json.decode(raw) as Map<String, dynamic>;

    currentBook = BibleBook.fromJson(bookName, decoded[bookName]);
    currentBookIndex = bookIndex;
    currentChapterIndex = chapterIndex ?? 0;

    notifyListeners();
  }

  void nextChapter() async {
    if (currentBook == null) return;

    if (currentChapterIndex < currentBook!.chapters.length - 1) {
      currentChapterIndex++;
    } else if (currentBookIndex < bibleOrder.length - 1) {
      await loadBook(currentBookIndex + 1);
      currentChapterIndex = 0;
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('currentBookIndex', currentBookIndex);
    await prefs.setInt('currentChapterIndex', currentChapterIndex);

    notifyListeners();
  }

  void prevChapter() async {
    if (currentBook == null) return;

    if (currentChapterIndex > 0) {
      currentChapterIndex--;
    } else if (currentBookIndex > 0) {
      await loadBook(currentBookIndex - 1);
      currentChapterIndex = currentBook!.chapters.length - 1;
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('currentBookIndex', currentBookIndex);
    await prefs.setInt('currentChapterIndex', currentChapterIndex);

    notifyListeners();
  }

  void setBookAndChapter(int bookIndex, int chapterIndex) async {
    await loadBook(bookIndex, chapterIndex: chapterIndex);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('currentChapterIndex', chapterIndex);

    notifyListeners();
  }
}
