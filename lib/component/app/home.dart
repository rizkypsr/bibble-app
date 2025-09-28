import 'package:animations/animations.dart';
import 'package:bible_app/constant/bible.dart';
import 'package:bible_app/page/content/chat.dart';
import 'package:bible_app/provider/app_provider.dart';
import 'package:flutter/material.dart';
import 'package:home_widget/home_widget.dart';
import 'package:provider/provider.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DailyBibleVerseCard extends StatefulWidget {
  const DailyBibleVerseCard({super.key, required this.theme});
  final ShadThemeData theme;

  @override
  State<DailyBibleVerseCard> createState() => _DailyBibleVerseCardState();
}

class _DailyBibleVerseCardState extends State<DailyBibleVerseCard> {
  String? verseText;
  String? reference;

  @override
  void initState() {
    super.initState();
    _loadVerse();
    HomeWidget.widgetClicked.listen((_) {
      _loadVerse(); // reload verse from SharedPreferences
    });
  }

  Future<void> _loadVerse() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;

    setState(() {
      verseText = prefs.getString('daily_bible_text') ?? 'Loading...';
      reference = prefs.getString('daily_bible_reference') ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: widget.theme.colorScheme.card,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Daily Bible Verse', style: widget.theme.textTheme.table),
              ],
            ),
            Text(
              verseText ?? 'Loading...',
              style: widget.theme.textTheme.list.copyWith(
                fontStyle: FontStyle.italic,
              ),
            ),
            Text(
              reference ?? '',
              style: widget.theme.textTheme.small.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget statsCard({required ShadThemeData theme}) {
  return GridView.count(
    crossAxisCount: 2,
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    children: [
      _buildStatCard(
        title: "Verses Read",
        value: "24",
        icon: Icons.menu_book,
        theme: theme,
      ),
      _buildStatCard(
        title: "Daily Streak",
        value: "7 days",
        icon: Icons.local_fire_department,
        theme: theme,
      ),
      _buildStatCard(
        title: "Questions Asked",
        value: "45",
        icon: Icons.chat_bubble,
        theme: theme,
      ),
      _buildStatCard(
        title: "Favourite Verse",
        value: "7",
        icon: Icons.favorite,
        theme: theme,
      ),
    ],
  );
}

Widget _buildStatCard({
  required String title,
  required String value,
  required ShadThemeData theme,
  IconData? icon, // new parameter
}) {
  return Card(
    color: Colors.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    child: Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 8,
        children: [
          if (icon != null)
            Icon(
              icon,
              size: 28,
              color: theme.colorScheme.primary,
            ), // 👈 icon on top
          Text(value, style: theme.textTheme.h3),
          Text(title, style: theme.textTheme.muted),
        ],
      ),
    ),
  );
}

Widget homeTopics({
  required ShadThemeData theme,
  required BuildContext context,
}) {
  return GridView.count(
    crossAxisCount: 2,
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    crossAxisSpacing: 8,
    mainAxisSpacing: 8,
    childAspectRatio: 3 / 2,
    children: topics.map((topic) {
      return InkWell(
        onTap: () {
          Navigator.push(
            context,
            PageRouteBuilder(
              transitionsBuilder:
                  (context, animation, secondaryAnimation, child) {
                    return FadeThroughTransition(
                      fillColor: theme.colorScheme.card,
                      animation: animation,
                      secondaryAnimation: secondaryAnimation,
                      child: child,
                    );
                  },
              pageBuilder: (context, animation, secondaryAnimation) =>
                  Chat(title: topic),
            ),
          );
        },
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                "assets/photo/topics_${topic.toLowerCase()}.jpg",
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
                cacheWidth: 200,
                cacheHeight: 180,
              ),
            ),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white),
                borderRadius: BorderRadius.circular(16),
                color: Colors.black45, // overlay
              ),
            ),
            Center(
              child: Text(
                topic,
                style: theme.textTheme.large.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      );
    }).toList(),
  );
}

Widget homeInput({
  required ShadThemeData theme,
  required BuildContext context,
}) {
  return InkWell(
    onTap: () {
      Navigator.push(
        context,
        PageRouteBuilder(
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeThroughTransition(
              fillColor: theme.colorScheme.card,
              animation: animation,
              secondaryAnimation: secondaryAnimation,
              child: child,
            );
          },
          pageBuilder: (context, animation, secondaryAnimation) =>
              Chat(title: 'Ask Me Anything'),
        ),
      );
    },
    child: Container(
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        color: theme.colorScheme.card, // light beige background
        borderRadius: BorderRadius.circular(40), // pill shape
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              enabled: false,
              style: theme.textTheme.p,
              onTap: () {},

              textInputAction: TextInputAction.send,
              decoration: const InputDecoration(
                hintText: "Ask me anything...",
                hintStyle: TextStyle(color: Colors.black),
                border: InputBorder.none,
              ),
            ),
          ),
          GestureDetector(
            child: Icon(Icons.send, color: theme.colorScheme.primary, size: 28),
          ),
        ],
      ),
    ),
  );
}
