import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:device_preview/device_preview.dart';

import 'package:pro/bottom_navigation.dart';
import 'package:pro/theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  AudioPlayer.global.setAudioContext(AudioContext());

  runApp(
    DevicePreview(
      enabled: true, // set false in production
      builder: (context) => ProviderScope(child: MyApp()),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeState = ref.watch(appThemeProvider);

    return MaterialApp(
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      debugShowCheckedModeBanner: false,
      home: BottomNavigation(),

      // ✅ SINGLE SOURCE OF TRUTH
      themeMode: themeState.mode,

      // 🌞 LIGHT THEME
      theme: ThemeData(
        splashColor: CupertinoColors.systemGrey6,
        canvasColor: Colors.white,
        disabledColor: CupertinoColors.systemGrey4,
        cardColor: CupertinoColors.white,
        dividerColor: Colors.grey,
        primaryColor: themeState.primaryColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: CupertinoColors.transparent,
        ),
        scaffoldBackgroundColor: CupertinoColors.systemGrey6,
        colorScheme: ColorScheme.fromSeed(
          seedColor: themeState.primaryColor,
          brightness: Brightness.light,
          onSurface: Colors.black,
        ),
        useMaterial3: true,
      ),

      // 🌙 DARK THEME
      darkTheme: ThemeData(
        splashColor: CupertinoColors.black,
        disabledColor: CupertinoColors.darkBackgroundGray,
        canvasColor: Colors.black,
        primaryColor: themeState.primaryColor,
        cardColor: CupertinoColors.darkBackgroundGray,
        dividerColor: CupertinoColors.systemGrey,
        appBarTheme: const AppBarTheme(
          backgroundColor: CupertinoColors.transparent,
        ),
        scaffoldBackgroundColor: CupertinoColors.black,
        colorScheme: ColorScheme.fromSeed(
          seedColor: themeState.primaryColor,
          brightness: Brightness.dark,
          onSurface: Colors.white,
        ),
        useMaterial3: true,
      ),
    );
  }
}
