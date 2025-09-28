import 'package:bible_app/component/app/settings.dart';
import 'package:bible_app/component/app/profile/help.dart';
import 'package:bible_app/layout/content_layout.dart';
import 'package:bible_app/page/content/help/help_payments.dart';
import 'package:bible_app/page/content/help/help_widgets.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class Help extends StatefulWidget {
  const Help({super.key});

  @override
  State<Help> createState() => _HelpState();
}

class _HelpState extends State<Help> {
  @override
  Widget build(BuildContext context) {
    final ShadThemeData theme = ShadTheme.of(context);

    return ContentLayout(
      appBar: helpAppBar(theme: theme),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            profileMenuCard(
              context,
              title: 'Payments and Subscriptions',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => HelpPayments()),
                );
              },
              isTransparent: true,
            ),
            profileMenuCard(
              context,
              title: 'Widgets',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => HelpWidgets()),
                );
              },
              isTransparent: true,
            ),
          ],
        ),
      ),
    );
  }
}
