import 'package:bible_app/component/app/settings.dart';
import 'package:bible_app/layout/content_layout.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    final ShadThemeData theme = ShadTheme.of(context);

    return ContentLayout(
      child: SingleChildScrollView(
        child: Column(
          spacing: 20,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            /// About Sections
            // profileMenuCard(context, title: "Bookmark", onTap: () {}),
            // profileMenuCard(context, title: "Settings", onTap: () {}),
            proContainer(theme: theme, context: context),

            profileSectionOne(theme: theme, context: context),
            profileSectionTwo(theme: theme, context: context),
          ],
        ),
      ),
    );
  }
}
