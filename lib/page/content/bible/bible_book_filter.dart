import 'package:bible_app/component/app/bible/bible_book_filter.dart';
import 'package:bible_app/constant/bible.dart';
import 'package:bible_app/layout/content_layout.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class BibleBookFilter extends StatefulWidget {
  final void Function({required int newBookIndex, required int newChapter})
  onSelected;

  const BibleBookFilter({super.key, required this.onSelected});

  @override
  State<BibleBookFilter> createState() => _BibleBookFilterState();
}

class _BibleBookFilterState extends State<BibleBookFilter> {
  final TextEditingController _searchController = TextEditingController();
  Map<String, int> filteredBibleBook = bibleOrder;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterBooks(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredBibleBook = bibleOrder;
      } else {
        filteredBibleBook = bibleOrder
            .map((key, value) => MapEntry(key, value))
            .entries
            .where(
              (entry) => entry.key.toLowerCase().contains(query.toLowerCase()),
            )
            .fold<Map<String, int>>({}, (map, entry) {
              map[entry.key] = entry.value;
              return map;
            });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final ShadThemeData theme = ShadTheme.of(context);

    return ContentLayout(
      appBar: bibleBookFilterAppBar(theme: theme),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            bibleBookFilterSearchButton(
              searchController: _searchController,
              onFilter: _filterBooks,
            ),
            ShadAccordion<String>(
              children: filteredBibleBook.entries.map((entry) {
                return ShadAccordionItem(
                  value: entry.key,

                  title: Text(entry.key),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List.generate(
                      entry.value, // replace with chapter count for that book
                      (chapter) => OutlinedButton(
                        onPressed: () {
                          final newBookIndex = bibleOrder.keys.toList().indexOf(
                            entry.key,
                          );
                          widget.onSelected(
                            newBookIndex: newBookIndex,
                            newChapter: chapter + 1,
                          );
                          Navigator.pop(context);
                        },
                        child: Text("${chapter + 1}"),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            // ...filteredBibleBook.entries.map((entry) {
            //   return ListTile(
            //     title: Text(entry.key),
            //     onTap: () {
            //       widget.onSelected(newBookIndex: entry.value, newChapter: 1);
            //     },
            //   );
            // }),
          ],
        ),
      ),
    );
  }
}
