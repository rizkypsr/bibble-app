import 'package:bible_app/client/app_widgets.dart';
import 'package:bible_app/component/app/bible.dart';
import 'package:bible_app/component/ui/toast.dart';
import 'package:bible_app/layout/content_layout.dart';
import 'package:bible_app/model/bible_model.dart';
import 'package:bible_app/provider/app_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/provider.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Bible extends StatefulWidget {
  const Bible({super.key});

  @override
  State<Bible> createState() => _BibleState();
}

class _BibleState extends State<Bible> {
  final ScrollController _scrollController = ScrollController();
  bool _showNavBar = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final appProvider = Provider.of<AppProvider>(context, listen: false);
      final prefs = await SharedPreferences.getInstance();

      final savedBookIndex = prefs.getInt('currentBookIndex') ?? 0;
      final savedChapterIndex = prefs.getInt('currentChapterIndex');

      await appProvider.loadBook(
        savedBookIndex,
        chapterIndex: savedChapterIndex,
      );
    });

    _scrollController.addListener(() {
      final position = _scrollController.position;
      final direction = position.userScrollDirection;

      final isAtTop = position.pixels <= 100;
      final isAtBottom = position.maxScrollExtent - position.pixels <= 100;

      if (isAtTop || isAtBottom) {
        _setShowNavBar(true);
        return;
      }

      if (direction == ScrollDirection.reverse) {
        _setShowNavBar(false);
      } else if (direction == ScrollDirection.forward) {
        _setShowNavBar(true);
      }
    });
  }

  void _setShowNavBar(bool value) {
    if (_showNavBar != value) {
      setState(() {
        _showNavBar = value;
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return ContentLayout(
      appBar: bibleAppBar(theme: theme, context: context),
      bibleNavigationBar: _showNavBar,
      customTopPadding: 0,
      customBottomPadding: 0,
      bibleNavigationBarWidget: Consumer<AppProvider>(
        builder: (context, appProvider, _) {
          final book = appProvider.currentBook;
          final chapter = appProvider.currentChapter;

          return bibleNavigationBarWidget(
            context: context,
            theme: theme,
            onPrevious: appProvider.prevChapter,
            onNext: appProvider.nextChapter,
            label: "${book?.name ?? ''} ${chapter?.chapterNumber ?? ''}",
            onSelected: ({required int newBookIndex, required int newChapter}) {
              appProvider.setBookAndChapter(newBookIndex, newChapter - 1);
            },
          );
        },
      ),
      child: Consumer<AppProvider>(
        builder: (context, appProvider, _) {
          final book = appProvider.currentBook;
          final chapter = appProvider.currentChapter;

          if (chapter == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              spacing: 20,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${book?.name ?? ''} ${chapter.chapterNumber}",
                  style: theme.textTheme.h3,
                  textAlign: TextAlign.center,
                ),
                ...chapter.verses.map((verse) {
                  return _verseText(
                    verse: verse,
                    theme: theme,
                    context: context,
                    bibleReference:
                        '${book?.name ?? ''} ${chapter.chapterNumber}:${verse.verseNumber}',
                  );
                }),
                const SizedBox(height: 50),
              ],
            ),
          );
        },
      ),
    );
  }
}

Widget _verseText({
  required BibleVerse verse,
  required ShadThemeData theme,
  required String bibleReference,
  required BuildContext context,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4.0),
    child: RichText(
      textAlign: TextAlign.justify,
      text: TextSpan(
        style: theme.textTheme.p.copyWith(color: theme.colorScheme.primary),
        children: [
          TextSpan(
            text: "${verse.verseNumber}. ${verse.text} ",
            style: theme.textTheme.p,
          ),
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: InkWell(
              onTap: () async {
                await AppWidget().updateFavouriteAppWidget(
                  bibleVerse: verse.text,
                  bibleReference: bibleReference,
                );

                CustomToast().successToast(
                  context: context,
                  title: 'Favourite verse changed',
                  alignment: Alignment.topCenter,
                );
              },
              child: Icon(
                Icons.favorite,
                color: theme.colorScheme.primary,
                size: 18,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
