import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mvvm_pop/theme/design_system.dart';
class BankingTheme {
  static ThemeData lightTheme = ThemeData(
    primarySwatch: Colors.blue,
    primaryColor: BankingDesignSystem.primaryColor,
    scaffoldBackgroundColor: BankingDesignSystem.backgroundColor,
    fontFamily: 'Inter',

    // AppBar Theme
    appBarTheme: const AppBarTheme(
      backgroundColor: BankingDesignSystem.primaryColor,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),

    // Card Theme
    cardTheme: CardThemeData(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(BankingDesignSystem.radiusMedium),
      ),
      color: BankingDesignSystem.surfaceColor,
    ),

    // Button Themes
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: BankingDesignSystem.primaryColor,
        foregroundColor: Colors.white,
        elevation: 2,
        padding: const EdgeInsets.symmetric(
          horizontal: BankingDesignSystem.spacingLarge,
          vertical: BankingDesignSystem.spacingMedium,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(BankingDesignSystem.radiusMedium),
        ),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: BankingDesignSystem.primaryColor,
        side: const BorderSide(color: BankingDesignSystem.primaryColor),
        padding: const EdgeInsets.symmetric(
          horizontal: BankingDesignSystem.spacingLarge,
          vertical: BankingDesignSystem.spacingMedium,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(BankingDesignSystem.radiusMedium),
        ),
      ),
    ),

    // Input Decoration Theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.grey.shade50,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(BankingDesignSystem.radiusMedium),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(BankingDesignSystem.radiusMedium),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(BankingDesignSystem.radiusMedium),
        borderSide: const BorderSide(color: BankingDesignSystem.primaryColor, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(BankingDesignSystem.radiusMedium),
        borderSide: const BorderSide(color: BankingDesignSystem.errorColor),
      ),
      contentPadding: const EdgeInsets.all(BankingDesignSystem.spacingMedium),
    ),

    // List Tile Theme
    listTileTheme: const ListTileThemeData(
      contentPadding: EdgeInsets.symmetric(
        horizontal: BankingDesignSystem.spacingMedium,
        vertical: BankingDesignSystem.spacingSmall,
      ),
    ),

    // Divider Theme
    dividerTheme: DividerThemeData(
      color: Colors.grey.shade300,
      thickness: 1,
      space: 1,
    ),
  );

  static ThemeData darkTheme = ThemeData(
    primarySwatch: Colors.blue,
    primaryColor: BankingDesignSystem.primaryColor,
    scaffoldBackgroundColor: const Color(0xFF121212),
    fontFamily: 'Inter',
    brightness: Brightness.dark,

    // AppBar Theme
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1F1F1F),
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
    ),

    // Card Theme
    cardTheme: CardThemeData(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(BankingDesignSystem.radiusMedium),
      ),
      color: const Color(0xFF1F1F1F),
    ),

    // Other theme properties...
  );
}