import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/settings_state.dart';
import 'services/settings_store.dart';
import 'models/app_settings.dart';
import 'screens/home_screen.dart';
import 'widgets/app_wallpaper.dart';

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

    return ValueListenableBuilder<SettingsState>(
      valueListenable: SettingsStore.instance.state,
      builder: (context, settings, _) {
        return MaterialApp(
          title: 'Habesha Gold',
          debugShowCheckedModeBanner: false,
          locale: settings.appLanguage.locale,
          localizationsDelegates: const [
            _FallbackMaterialLocalizationsDelegate(),
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          builder: (context, child) {
            final direction = settings.appLanguage.isRtl
                ? TextDirection.rtl
                : TextDirection.ltr;
            return Directionality(
              textDirection: direction,
              child: AppWallpaperLayer(
                child: child ?? const SizedBox.shrink(),
              ),
            );
          },
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: colorScheme,
            scaffoldBackgroundColor: Colors.transparent,
            snackBarTheme: const SnackBarThemeData(
              backgroundColor: _surfacePlum,
              contentTextStyle: TextStyle(color: Colors.white),
              behavior: SnackBarBehavior.floating,
            ),
          ),
          home: const HabeshaHomeScreen(),
        );
      },
    );
  }
}

class _FallbackMaterialLocalizationsDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const _FallbackMaterialLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<MaterialLocalizations> load(Locale locale) {
    final effectiveLocale =
        GlobalMaterialLocalizations.delegate.isSupported(locale)
            ? locale
            : const Locale('en');
    return GlobalMaterialLocalizations.delegate.load(effectiveLocale);
  }

  @override
  bool shouldReload(_FallbackMaterialLocalizationsDelegate old) => false;
}