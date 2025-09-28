import 'dart:ui';

import 'package:bible_app/component/app/app_widget/daily_bible_verse_widget.dart';
import 'package:bible_app/constant/app_widget.dart';
import 'package:bible_app/constant/bible.dart';
import 'package:bible_app/model/bible_model.dart';
import 'package:home_widget/home_widget.dart';
import 'dart:math';
import 'package:shared_preferences/shared_preferences.dart';

class AppWidget {
  Future<void> updateDailyBibleVerseAppWidget() async {
    final prefs = await SharedPreferences.getInstance();

    final todayKey = DateTime.now().toIso8601String().substring(
      0,
      10,
    ); // YYYY-MM-DD
    final savedDate = prefs.getString('daily_bible_date');

    // If the verse for today already exists, just use it
    if (savedDate == todayKey) {
      final verseText = prefs.getString('daily_bible_text') ?? '';
      final reference = prefs.getString('daily_bible_reference') ?? '';

      await HomeWidget.saveWidgetData<String>('bible_verse', verseText);
      await HomeWidget.saveWidgetData<String>('bible_reference', reference);
      await HomeWidget.updateWidget(
        iOSName: dailyBibleVerseAppWidgetName,
        androidName: dailyBibleVerseAppWidgetName,
      );
      return;
    }

    // await prefs.remove('daily_bible_text');
    // await prefs.remove('daily_bible_reference');
    // await prefs.remove('daily_bible_date');

    // Otherwise, generate a new verse
    final random = Random();
    final verse = versesList[random.nextInt(versesList.length)];

    final verseText = verse.text;
    final reference = verse.verse;

    await prefs.setString('daily_bible_text', verseText);
    await prefs.setString('daily_bible_reference', reference);
    await prefs.setString('daily_bible_date', todayKey);

    await HomeWidget.saveWidgetData<String>('bible_verse', verseText);
    await HomeWidget.saveWidgetData<String>('bible_reference', reference);

    await HomeWidget.updateWidget(
      iOSName: dailyBibleVerseAppWidgetName,
      androidName: dailyBibleVerseAppWidgetName,
    );
  }

  Future<void> updateFavouriteAppWidget({
    required String bibleVerse,
    required String bibleReference,
  }) async {
    await HomeWidget.saveWidgetData<String>(
      'favourite_bible_verse',
      bibleVerse,
    );
    await HomeWidget.saveWidgetData<String>(
      'favourite_bible_reference',
      bibleReference,
    );
    await HomeWidget.updateWidget(
      androidName: favouriteBibleVerseAppWidgetName,
      iOSName: favouriteBibleVerseAppWidgetName,
    );
  }
}
