import 'package:bible_app/component/app/help/widgets.dart';
import 'package:bible_app/component/app/profile/help.dart';
import 'package:bible_app/component/app/settings.dart';
import 'package:bible_app/layout/content_layout.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class HelpWidgets extends StatefulWidget {
  const HelpWidgets({super.key});

  @override
  State<HelpWidgets> createState() => _HelpWidgetsState();
}

class _HelpWidgetsState extends State<HelpWidgets> {
  @override
  Widget build(BuildContext context) {
    final ShadThemeData theme = ShadTheme.of(context);

    return ContentLayout(
      appBar: helpAppBar(theme: theme),
      child: SingleChildScrollView(
        child: Column(
          spacing: 10,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            profileMenuCard(
              context,
              title: 'I cant add widgets on my lock screen',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => widgetCantAddWidget(theme: theme),
                  ),
                );
              },
              isTransparent: true,
            ),
            profileMenuCard(
              context,
              title: 'I dont know how to add the widget',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => widgetDontKnowHowToAddWidget(theme: theme),
                  ),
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
