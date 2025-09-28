import 'package:bible_app/client/app_widgets.dart';
import 'package:bible_app/page/content/premium.dart';
import 'package:bible_app/provider/app_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:home_widget/home_widget.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:workmanager/workmanager.dart';

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    switch (task) {
      case "generate_daily_bible_verse":
        await AppWidget().updateDailyBibleVerseAppWidget();
        break;
      default:
        break;
    }
    return Future.value(true);
  });
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await HomeWidget.setAppGroupId('group.com.example.bibleApp');

  await AppWidget().updateDailyBibleVerseAppWidget();

  Workmanager().initialize(callbackDispatcher);
  Workmanager().registerOneOffTask(
    "sync-bible-verse",
    "generate_daily_bible_verse",
    initialDelay: const Duration(seconds: 3),
  );

  // print('anjing3');

  // Uri? launchedFromWidget = await HomeWidget.initiallyLaunchedFromHomeWidget();

  // Schedule daily task
  Workmanager().registerPeriodicTask(
    "sync-bible-verse-app-widget",
    "generate_daily_bible_verse",
    frequency: const Duration(days: 1),
    existingWorkPolicy: ExistingPeriodicWorkPolicy.replace,
    initialDelay: const Duration(seconds: 10),
  );

  runApp(ChangeNotifierProvider(create: (_) => AppProvider(), child: MyApp()));
}

class MyApp extends StatelessWidget {
  final bool startAtHome;
  const MyApp({super.key, this.startAtHome = false});

  @override
  Widget build(BuildContext context) {
    return ShadApp.custom(
      themeMode: ThemeMode.light,
      theme: ShadThemeData(
        brightness: Brightness.light,

        colorScheme: ShadColorScheme(
          background: Color(0xFFE4E0E1),
          foreground: Color(0xFF2F2F2F),

          card: Color(0xFFDCC5B2), // warm beige card
          cardForeground: Color(0xFF2F2F2F),

          popover: Color(0xFFFFF8F0),
          popoverForeground: Color(0xFF2F2F2F),

          primary: Color(0xFF493628), // terracotta
          primaryForeground: Colors.white,

          secondary: Color(0xFF3D5A40), // olive green
          secondaryForeground: Colors.white,

          muted: Color(0xFFF2E6D9), // lighter beige for subtle areas
          mutedForeground: Color(0xFF6B6B6B),

          accent: Color(0xFFAB886D), // goldenrod accent
          accentForeground: Color(0xFF2F2F2F),

          destructive: Color(0xFFD62828),

          destructiveForeground: Colors.white,

          border: Color(0xFFE0D6C8),
          input: Color(0xFFF5ECE2),
          ring: Color(0xFFAB886D),
          selection: Color(0xFF493628),
        ),
        textTheme: ShadTextTheme.fromGoogleFont(GoogleFonts.lexend),
      ),
      darkTheme: ShadThemeData(
        brightness: Brightness.dark,
        colorScheme: ShadColorScheme.fromName('red'),
      ),

      appBuilder: (context) {
        return MaterialApp(
          theme: Theme.of(context),
          home: ShadToaster(child: Premium()),
        );
      },
    );
  }
}
