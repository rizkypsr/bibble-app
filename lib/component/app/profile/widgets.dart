import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

AppBar widgetsAppBar({required ShadThemeData theme}) {
  return AppBar(
    backgroundColor: Colors.white,
    title: Text('Widgets', style: theme.textTheme.h3),
  );
}

Widget dailyBibleVerseWidget({required ShadThemeData theme}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 12,
    children: [
      Text(
        'Daily Bible Verse',
        style: theme.textTheme.small.copyWith(fontWeight: FontWeight.bold),
      ),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.colorScheme.card, // theme background for the widget
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white, width: 2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '"I can do all things through Christ who strengthens me."',
              style: theme.textTheme.p.copyWith(fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 12),
            Text('- Philippians 4:13', style: theme.textTheme.small),
          ],
        ),
      ),
    ],
  );
}
