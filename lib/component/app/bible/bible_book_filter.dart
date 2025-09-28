import 'package:bible_app/constant/bible.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

AppBar bibleBookFilterAppBar({required ShadThemeData theme}) {
  return AppBar(
    backgroundColor: Colors.white,
    title: Text('Reference', style: theme.textTheme.h3),
  );
}

Widget bibleBookFilterSearchButton({
  required TextEditingController searchController,
  required Function(String) onFilter,
}) {
  return ShadInput(
    controller: searchController,
    placeholder: const Text('Search'),
    padding: EdgeInsets.all(16),
    onChanged: onFilter,
    leading: const Padding(
      padding: EdgeInsets.all(4.0),
      child: Icon(Icons.search),
    ),
    decoration: ShadDecoration(
      border: ShadBorder.all(color: Colors.black, width: 2),

      // focusedBorder: ShadBorder.all(width: 2),
    ),
  );
}
