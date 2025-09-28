import 'package:bible_app/component/app/bible.dart';
import 'package:bible_app/constant/bible.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Content Layout as StatefulWidget
class ContentLayout extends StatefulWidget {
  final Widget child;
  final AppBar? appBar;
  final double? customHorizontalPadding;
  final double? customBottomPadding;
  final double? customTopPadding;
  final bool bibleNavigationBar;
  final Widget? bibleNavigationBarWidget;
  

  const ContentLayout({
    super.key,
    required this.child,
    this.appBar,
    this.customHorizontalPadding,
    this.customBottomPadding,
    this.customTopPadding,
    this.bibleNavigationBar = false,
    this.bibleNavigationBarWidget
  });

  @override
  State<ContentLayout> createState() => _ContentLayoutState();
}

class _ContentLayoutState extends State<ContentLayout> {
  @override
  Widget build(BuildContext context) {
    final ShadThemeData theme = ShadTheme.of(context);

    return Scaffold(
      appBar: widget.appBar,
      floatingActionButton: AnimatedSlide(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        offset: widget.bibleNavigationBar ? Offset.zero : const Offset(0, 1),
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 250),
          opacity: widget.bibleNavigationBar ? 1 : 0,
          child: widget.bibleNavigationBarWidget
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: SafeArea(
        child: ShadToaster(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.white, Color(0xFFAB886D)],
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(
                left: widget.customHorizontalPadding ?? 24.0,
                right: widget.customHorizontalPadding ?? 24.0,
                top: widget.customTopPadding ?? 36.0,
                bottom: widget.customBottomPadding ?? 0,
              ),
              child: SizedBox(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                child: widget.child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
