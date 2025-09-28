import 'package:bible_app/page/content/bible/bible_book_filter.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'dart:ui';

Widget bibleNavigationBarWidget({
  required BuildContext context,
  required ShadThemeData theme,
  required VoidCallback onPrevious,
  required VoidCallback onNext,
  required String label,
  required void Function({required int newBookIndex, required int newChapter})
  onSelected,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
    child: Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: theme.colorScheme.card,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: onPrevious,
            child: const Icon(Icons.chevron_left, size: 35),
          ),
          Expanded(
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BibleBookFilter(onSelected: onSelected),
                  ),
                );
              },

              child: Text(
                label,
                style: theme.textTheme.h4,
                textAlign: TextAlign.center,
              ),
            ),
          ),
          GestureDetector(
            onTap: onNext,
            child: const Icon(Icons.chevron_right, size: 35),
          ),
        ],
      ),
    ),
  );
}

AppBar bibleAppBar({
  required ShadThemeData theme,
  required BuildContext context,
}) {
  return AppBar(
    backgroundColor: Colors.white,
    title: Row(
      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          onTap: () => Navigator.pop(context),
          child: Container(
            padding: EdgeInsets.all(8), // space around the icon
            decoration: BoxDecoration(
              color: theme.colorScheme.card, // background color
              shape: BoxShape.circle, // makes it circular
            ),
            child: Icon(
              Icons.chevron_left,
              color: theme.colorScheme.primary, // icon color
              size: 28, // icon size
            ),
          ),
        ),
        Expanded(
          child: Text(
            "Bible",
            style: theme.textTheme.h3,
            textAlign: TextAlign.center,
          ),
        ),
        // Text(''),
        // Container(
        //   padding: EdgeInsets.all(8), // space around the icon
        //   decoration: BoxDecoration(
        //     color: theme.colorScheme.card, // background color
        //     shape: BoxShape.circle, // makes it circular
        //   ),
        //   child: Icon(
        //     Icons.search,
        //     color: theme.colorScheme.primary, // icon color
        //     size: 28, // icon size
        //   ),
        // ),
      ],
    ),
    automaticallyImplyLeading: false,
  );
}
