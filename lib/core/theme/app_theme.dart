import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_money/core/theme/app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.primaryGreen,
    scaffoldBackgroundColor: AppColors.scaffoldBackground,

    cardColor: AppColors.cardBackground,
    dividerColor: AppColors.dividerColor,

    colorScheme: const ColorScheme.light(
      primary: AppColors.primaryGreen,
      secondary: AppColors.accentGreen,
      error: AppColors.expenseRed,
      surface: AppColors.scaffoldBackground,
      surfaceBright: Color.fromARGB(255, 255, 255, 255),
      onSecondary: Color.fromARGB(255, 75, 85, 99),
    ),

    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: AppColors.textPrimary,
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),
      titleLarge: TextStyle(
        color: AppColors.textPrimary,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
      titleMedium: TextStyle(
        color: AppColors.textPrimary,
        fontSize: 16,
        fontWeight: FontWeight.w800,
      ),
      bodyMedium: TextStyle(color: AppColors.textSecondary, fontSize: 14),
      bodySmall: TextStyle(color: AppColors.textHint, fontSize: 12),
    ),

    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.primaryGreen,
      foregroundColor: Colors.white,
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: AppColors.primaryGreen,
      unselectedItemColor: AppColors.textHint,
      showUnselectedLabels: true,
    ),
  );

  // Dark Theme (newly created)
  static final ThemeData darkTheme = ThemeData(
    textTheme: GoogleFonts.robotoTextTheme(),
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF429690), // Consistent seed color
      brightness: Brightness.dark, // Crucial for dark theme
      primary: const Color(
        0xFF90CAF9,
      ), // A lighter primary for dark mode (e.g., Light Blue)
      onPrimary: Colors
          .black, // Text on primary for dark mode (contrast with light primary)
      surface: const Color(
        0xFF0F1B26,
      ), // Dark background for cards, sheets etc.
      onSurface: Colors.white, // Text on surface (white)
      inverseSurface: const Color(
        0xFF429690,
      ), // Used for inverted surfaces (can be original primary)
      surfaceContainer: const Color(
        0xFF429690,
      ), // A darker shade for containers/cards
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color.fromARGB(
        255,
        139,
        0,
        0,
      ), // Darker red for dark mode app bar
      elevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarIconBrightness:
            Brightness.light, // Light icons on dark background
        statusBarBrightness: Brightness.dark, // For iOS and consistency
      ),
    ),
  );
}
