import 'package:bible_app/page/content/premium.dart';
import 'package:bible_app/page/content/profile/help.dart';
import 'package:bible_app/page/content/profile/widgets.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

Widget proContainer({
  required ShadThemeData theme,
  required BuildContext context,
}) {
  return InkWell(
    onTap: () {
      Navigator.push(context, MaterialPageRoute(builder: (_) => Premium()));
    },
    child: Container(
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: [theme.colorScheme.card, theme.colorScheme.primary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      "Bible App",
                      style: theme.textTheme.h3.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.foreground,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        "PRO",
                        style: theme.textTheme.small.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  "Unlock all games, unlimited journal entries and widgets",
                  style: theme.textTheme.small,
                ),
              ],
            ),
          ),
          ShadBadge(
            padding: EdgeInsets.all(8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "BUY NOW",
                  style: theme.textTheme.small.copyWith(color: Colors.white),
                ),
                Icon(Icons.chevron_right, color: Colors.white, size: 24),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

Widget profileSectionOne({
  required ShadThemeData theme,
  required BuildContext context,
}) {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: theme.colorScheme.primary, width: 2),
    ),
    child: Column(
      children: [
        profileMenuCard(
          context,
          title: 'Widgets',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => Widgets()),
            );
          },
          isTop: true,
          isBottom: true,
        ),
        // profileMenuCard(
        //   context,
        //   title: 'Language',
        //   onTap: () {},
        //   isBottom: true,
        // ),
      ],
    ),
  );
}

Widget profileSectionTwo({
  required ShadThemeData theme,
  required BuildContext context,
}) {
  return Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: theme.colorScheme.primary, width: 2),
    ),
    child: Column(
      children: [
        profileMenuCard(
          context,
          title: 'About Us',
          onTap: () => showAboutUsDialog(context: context, theme: theme),
          isTop: true,
        ),
        profileMenuCard(context, title: 'Rate us 5-star', onTap: () {}),
        profileMenuCard(
          context,
          title: 'Help',
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => Help()));
          },
        ),
        profileMenuCard(
          context,
          title: 'Sign Out',
          onTap: () => showSignOutDialog(context: context, theme: theme),
          isBottom: true,
        ),
      ],
    ),
  );
}

Widget profileMenuCard(
  BuildContext context, {
  required String title,
  Widget? trailing,
  required VoidCallback onTap,
  bool isTop = false,
  bool isBottom = false,
  bool isTransparent = false,
}) {
  final ShadThemeData theme = ShadTheme.of(context);
  return InkWell(
    onTap: onTap,
    child: Container(
      padding: EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: isTransparent ? Colors.transparent : theme.colorScheme.card,
        borderRadius: BorderRadius.only(
          topLeft: isTop ? Radius.circular(12) : Radius.zero,
          topRight: isTop ? Radius.circular(12) : Radius.zero,
          bottomLeft: isBottom ? Radius.circular(12) : Radius.zero,
          bottomRight: isBottom ? Radius.circular(12) : Radius.zero,
        ),
        border: Border(
          bottom: BorderSide(
            color: theme.colorScheme.primary,
            width: 1, // thickness of the bottom border
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: theme.textTheme.small.copyWith(
                fontWeight: FontWeight.bold,
              ),
              maxLines: 2,
              overflow: TextOverflow.visible, // let it wrap
              softWrap: true, // ensure wrapping
            ),
          ),
          Icon(Icons.chevron_right, size: 28),
        ],
      ),
    ),
  );
}

void showAboutUsDialog({
  required BuildContext context,
  required ShadThemeData theme,
}) {
  showShadDialog(
    context: context,
    builder: (context) => FractionallySizedBox(
      widthFactor: 0.8,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: ShadDialog(
          closeIcon: Text(''),
          border: BoxBorder.all(),
          title: Text('About Us', style: theme.textTheme.h4),
          description: Text(
            "Welcome to our Bible App! This app helps you read and reflect on daily Bible verses, in a fun way. We hope this app blesses your day!",
          ),
          actions: [
            ShadButton(
              child: const Text('Close'),
              onPressed: () {
                Navigator.pop(context); // closes the dialog
              },
            ),
          ],

          child: Container(
            width: 250,
            padding: const EdgeInsets.all(5),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                Row(
                  children: [
                    Icon(Icons.info, color: theme.colorScheme.primary),
                    const SizedBox(width: 8),
                    Text(
                      'Version',
                      style: theme.textTheme.small.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text('1.0.0', style: theme.textTheme.small),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.email, color: theme.colorScheme.primary),
                    const SizedBox(width: 8),
                    Text(
                      'Contact',
                      style: theme.textTheme.small.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text('support@bibleapp.com', style: theme.textTheme.small),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  "Thank you for using our app! We hope it brings you daily inspiration.",
                  style: theme.textTheme.small,
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

void showSignOutDialog({
  required BuildContext context,
  required ShadThemeData theme,
}) {
  showShadDialog(
    context: context,
    builder: (context) => FractionallySizedBox(
      widthFactor: 0.8,
      child: ShadDialog.alert(
        title: const Text('Sign Out?'),
        description: const Padding(
          padding: EdgeInsets.only(bottom: 8),
          child: Text('Are you sure you want to sign out?'),
        ),
        actions: [
          ShadButton.outline(
            child: const Text('Cancel'),
            onPressed: () => Navigator.of(context).pop(false),
          ),
          ShadButton(
            child: const Text('Continue'),
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    ),
  );
}
