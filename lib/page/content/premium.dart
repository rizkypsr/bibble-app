import 'package:bible_app/component/app/chat.dart';
import 'package:bible_app/component/app/home.dart';
import 'package:bible_app/component/app/premium.dart';
import 'package:bible_app/constant/bible.dart';
import 'package:bible_app/layout/content_layout.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class Premium extends StatefulWidget {
  const Premium({super.key});

  @override
  State<Premium> createState() => _PremiumState();
}

class _PremiumState extends State<Premium> {
  @override
  Widget build(BuildContext context) {
    final ShadThemeData theme = ShadTheme.of(context);

    return ContentLayout(
      customHorizontalPadding: 0,
      customTopPadding: 0,
      child: SingleChildScrollView(
        child: Column(
          spacing: 10,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            premiumHeader(theme: theme, context: context),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                spacing: 5,
                children: [
                  premiumBenefits(theme: theme),
                  PremiumFooter(theme: theme),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
