import 'package:flutter/material.dart';

class HabeshaConnectTheme {
  // Warm cultural palette: terracotta, gold, warm ivory, deep charcoal/navy ink
  static const Color deepCharcoal = Color(0xFF1A1817);
  static const Color warmNavy = Color(0xFF1E2A3A);
  static const Color warmIvory = Color(0xFFFAF6F0);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color terracotta = Color(0xFFC85A32);
  static const Color warmGold = Color(0xFFC9972C);
  static const Color softSand = Color(0xFFF1E8DC);
  static const Color mutedInk = Color(0xFF635B53);
  static const Color hairline = Color(0xFFE5DDD2);

  static ThemeData get lightTheme {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: warmIvory,
      colorScheme: const ColorScheme.light(
        primary: terracotta,
        onPrimary: Colors.white,
        secondary: warmGold,
        onSecondary: deepCharcoal,
        surface: cardSurface,
        onSurface: deepCharcoal,
        surfaceContainerHighest: softSand,
        outlineVariant: hairline,
      ),
    );

    return base.copyWith(
        appBarTheme: const AppBarTheme(        
        backgroundColor: warmIvory,
        foregroundColor: deepCharcoal,
        elevation: 0,
        scrolledUnderElevation: 0.5,
      ),
      listTileTheme: ListTileThemeData(
        tileColor: Colors.transparent,
        selectedTileColor: Colors.transparent,
        iconColor: mutedInk,
        textColor: deepCharcoal, 
      ),
      cardTheme: CardThemeData(
        color: cardSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: hairline),
        ),
      ),
      switchTheme: SwitchThemeData(
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return terracotta;
          }
          return softSand;
        }),
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.white;
          }
          return mutedInk;
        }),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: cardSurface,
        indicatorColor: softSand,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? terracotta : mutedInk,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? terracotta : mutedInk,
            size: 22,
          );
        }),
      ),
    );
  }
  static ThemeData get datingTheme {
    const bg = Color(0xFF141112);
    const surface = Color(0xFF1E181A);
    const terracotta = Color(0xFFD96B43);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bg,
      colorScheme: ColorScheme.fromSeed(
        seedColor: terracotta,
        brightness: Brightness.dark,
        surface: surface,
      ),
      cardColor: surface,
    );
  }
}
