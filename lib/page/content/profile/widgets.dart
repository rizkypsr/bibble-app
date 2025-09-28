import 'package:bible_app/component/app/home.dart';
import 'package:bible_app/component/app/profile/widgets.dart';
import 'package:bible_app/layout/content_layout.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class Widgets extends StatefulWidget {
  const Widgets({super.key});

  @override
  State<Widgets> createState() => _WidgetsState();
}

class _WidgetsState extends State<Widgets> {
  @override
  Widget build(BuildContext context) {
    final ShadThemeData theme = ShadTheme.of(context);

    return ContentLayout(
      appBar: widgetsAppBar(theme: theme),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 15,
          children: [
            Text('Home Screen', style: theme.textTheme.h2),
            dailyBibleVerseWidget(theme: theme),
          ],
        ),
      ),
    );
  }
}
