import 'package:bible_app/component/app/help/help.dart';
import 'package:bible_app/layout/content_layout.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class HelpLayout extends StatelessWidget {
  final Widget child;

  const HelpLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final ShadThemeData theme = ShadTheme.of(context);

    return ContentLayout(
      appBar: helpAppBar(theme: theme),
      child: SingleChildScrollView(child: child),
    );
  }
}
