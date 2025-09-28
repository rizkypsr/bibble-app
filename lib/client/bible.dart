import 'dart:convert';

import 'package:bible_app/constant/bible.dart';
import 'package:bible_app/model/bible_model.dart';
import 'package:flutter/services.dart';

class BibleClass {
  Future<List<BibleBook>> loadAllBooks() async {
    List<BibleBook> books = [];

    for (int i = 0; i < bibleOrder.keys.length; i++) {
      final bookName = bibleOrder.keys.elementAt(i);
      final raw = await rootBundle.loadString(
        "assets/bible_data/$bookName.json",
      );
      final decoded = json.decode(raw) as Map<String, dynamic>;

      final book = BibleBook.fromJson(bookName, decoded[bookName]);
      books.add(book);
    }

    return books;
  }
}
