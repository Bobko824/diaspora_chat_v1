import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models/app_settings.dart';
import 'screens/home_screen.dart';

const String _gabataSettingsStorageKey = 'gabata_settings_json';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final initialSettings = GabataSettings.fromJsonString(
    prefs.getString(_gabataSettingsStorageKey),
  );
  runApp(HabeshaGoldApp(initialSettings: initialSettings));
}

class HabeshaGoldApp extends StatelessWidget {
  const HabeshaGoldApp({super.key, required this.initialSettings});

  final GabataSettings initialSettings;

  static const Color _bgPlum = Color(0xFF1A0B1E);
  static const Color _surfacePlum = Color(0xFF28122E);
  static const Color _champagneGold = Color(0xFFE6C27A);

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.dark(
      primary: _champagneGold,
      onPrimary: _bgPlum,
      secondary: const Color(0xFFF3D999),
      onSecondary: _bgPlum,
      surface: _surfacePlum,
      onSurface: Colors.white,
    );

    return MaterialApp(
      title: 'Habesha Gold',
      debugShowCheckedModeBanner: false,
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [
        Locale('en'),
        Locale('am'),
        Locale('om'),
        Locale('so'),
        Locale('ar'),
      ],
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: _bgPlum,
        snackBarTheme: const SnackBarThemeData(
          backgroundColor: _surfacePlum,
          contentTextStyle: TextStyle(color: Colors.white),
          behavior: SnackBarBehavior.floating,
        ),
      ),
      home: const HabeshaHomeScreen(),
    );
  }
}