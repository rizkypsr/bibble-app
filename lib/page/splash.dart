import 'package:animations/animations.dart';
import 'package:bible_app/page/content/bible.dart';
import 'package:bible_app/page/content/home.dart';
import 'package:bible_app/page/content/settings.dart';
import 'package:flutter/material.dart';
import 'package:home_widget/home_widget.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class MyHomePage extends StatefulWidget {
  final bool startAtHome;
  const MyHomePage({super.key, this.startAtHome = false});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int currentPageIndex = 0;

  @override
  void initState() {
    super.initState();

    // Set initial page
    currentPageIndex = widget.startAtHome ? 0 : 0; // default 0 anyway

    // Listen for widget clicks while the app is running
    HomeWidget.widgetClicked.listen((Uri? uri) {
      if (uri != null) {
        print("Widget clicked: $uri");

        setState(() {
          currentPageIndex = 0; // always move to Home
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final ShadThemeData theme = ShadTheme.of(context);

    return Scaffold(
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (int index) {
          if (index == 1) {
            // Chat tab → Push new page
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
                    Bible(),
              ),
            );
          } else {
            // Home or Profile → swap in body and show nav again
            setState(() {
              currentPageIndex = index;
            });
          }
        },
        backgroundColor: Colors.white,
        indicatorColor: theme.colorScheme.primary,
        selectedIndex: currentPageIndex,
        destinations: const <Widget>[
          NavigationDestination(
            selectedIcon: Icon(Icons.home),
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.menu_book_rounded),
            icon: Icon(Icons.menu_book_outlined),
            label: 'Bible',
          ),
          // NavigationDestination(
          //   selectedIcon: Icon(Icons.chat_bubble),
          //   icon: Icon(Icons.chat_bubble_outline),
          //   label: 'Chat',
          // ),
          NavigationDestination(
            selectedIcon: Icon(Icons.menu),
            icon: Icon(Icons.menu_outlined),
            label: 'Settings',
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE4E0E1), Color.fromARGB(255, 199, 97, 15)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        // Only keep Home & Profile here
        child: currentPageIndex == 0 ? const Home() : const Profile(),
      ),
    );
  }
}
