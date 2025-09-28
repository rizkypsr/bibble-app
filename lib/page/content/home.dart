import 'package:bible_app/client/app_widgets.dart';
import 'package:bible_app/client/bible.dart';
import 'package:bible_app/component/app/chat.dart';
import 'package:bible_app/component/app/home.dart';
import 'package:bible_app/component/app/settings.dart';
import 'package:bible_app/constant/bible.dart';
import 'package:bible_app/layout/content_layout.dart';
import 'package:bible_app/model/bible_model.dart';
import 'package:bible_app/page/content/bible.dart';
import 'package:bible_app/provider/app_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // @override
  // void initState() {
  //   super.initState();
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     _precacheTopicImages();
  //   });
  // }

  // void _precacheTopicImages() {
  //   for (var topic in topics) {
  //     precacheImage(
  //       AssetImage("assets/photo/topics_${topic.toLowerCase()}.jpg"),
  //       context,
  //     );
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    final ShadThemeData theme = ShadTheme.of(context);

    return ContentLayout(
      bibleNavigationBarWidget: homeInput(theme: theme, context: context),
      bibleNavigationBar: true,
      customBottomPadding: 80,
      child: SingleChildScrollView(
        child: Column(
          spacing: 20,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome, Chris',
              style: theme.textTheme.h2,
              textAlign: TextAlign.center,
            ),

            DailyBibleVerseCard(theme: theme),
            proContainer(theme: theme, context: context),
            Text('Topics', style: theme.textTheme.h3),
            homeTopics(theme: theme, context: context),
            // homeInput(theme: theme, context: context),
            // chatInput(controller: controller, sendMessage: sendMessage, theme: theme, isFirstChat: isFirstChat)
            // Text('Your Stats', style: theme.textTheme.h3),
            // statsCard(theme: theme),
          ],
        ),
      ),
    );
  }
}
