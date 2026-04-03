import 'package:flutter/material.dart';
import '../colors/story_colors.dart';
import '../typography/story_text_styles.dart';

class StoryTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,

      colorScheme: ColorScheme.light(
        primary: StoryColors.primary.color,
        secondary: StoryColors.secondary.color,
        tertiary: StoryColors.accent.color,
        surface: StoryColors.surface.color,
        error: StoryColors.error.color,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onTertiary: StoryColors.textPrimary.color,
        onSurface: StoryColors.textPrimary.color,
        onError: Colors.white,
      ),

      scaffoldBackgroundColor: StoryColors.background.color,

      appBarTheme: AppBarTheme(
        backgroundColor: StoryColors.surface.color,
        surfaceTintColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
        titleTextStyle: StoryTextStyles.titleLarge.copyWith(
          color: StoryColors.textPrimary.color,
        ),
        iconTheme: IconThemeData(color: StoryColors.primary.color),
      ),

      textTheme: TextTheme(
        displayLarge: StoryTextStyles.displayLarge.copyWith(
          color: StoryColors.textPrimary.color,
        ),
        displayMedium: StoryTextStyles.displayMedium.copyWith(
          color: StoryColors.textPrimary.color,
        ),
        displaySmall: StoryTextStyles.displaySmall.copyWith(
          color: StoryColors.textPrimary.color,
        ),
        headlineLarge: StoryTextStyles.headlineLarge.copyWith(
          color: StoryColors.textPrimary.color,
        ),
        headlineMedium: StoryTextStyles.headlineMedium.copyWith(
          color: StoryColors.textPrimary.color,
        ),
        headlineSmall: StoryTextStyles.headlineSmall.copyWith(
          color: StoryColors.textPrimary.color,
        ),
        titleLarge: StoryTextStyles.titleLarge.copyWith(
          color: StoryColors.textPrimary.color,
        ),
        titleMedium: StoryTextStyles.titleMedium.copyWith(
          color: StoryColors.textPrimary.color,
        ),
        titleSmall: StoryTextStyles.titleSmall.copyWith(
          color: StoryColors.textSecondary.color,
        ),
        bodyLarge: StoryTextStyles.bodyLarge.copyWith(
          color: StoryColors.textPrimary.color,
        ),
        bodyMedium: StoryTextStyles.bodyMedium.copyWith(
          color: StoryColors.textSecondary.color,
        ),
        bodySmall: StoryTextStyles.bodySmall.copyWith(
          color: StoryColors.textSecondary.color,
        ),
        labelLarge: StoryTextStyles.labelLarge.copyWith(
          color: StoryColors.textPrimary.color,
        ),
        labelMedium: StoryTextStyles.labelMedium.copyWith(
          color: StoryColors.textSecondary.color,
        ),
        labelSmall: StoryTextStyles.labelSmall.copyWith(
          color: StoryColors.textSecondary.color,
        ),
      ),

      cardTheme: CardThemeData(
        color: StoryColors.surface.color,
        elevation: 1,
        shadowColor: StoryColors.primary.color.withValues(alpha: 0.08),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: StoryColors.primary.color,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: StoryTextStyles.labelLarge,
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: StoryColors.primary.color,
          textStyle: StoryTextStyles.labelLarge,
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: StoryColors.surface.color,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: StoryColors.textSecondary.color.withValues(alpha: 0.3),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: StoryColors.textSecondary.color.withValues(alpha: 0.3),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: StoryColors.secondary.color, width: 2),
        ),
        labelStyle: StoryTextStyles.bodyMedium.copyWith(
          color: StoryColors.textSecondary.color,
        ),
      ),

      iconTheme: IconThemeData(color: StoryColors.textPrimary.color),

      dividerTheme: DividerThemeData(
        color: StoryColors.textSecondary.color.withValues(alpha: 0.2),
        thickness: 1,
      ),

      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: StoryColors.surface.color,
        selectedItemColor: StoryColors.primary.color,
        unselectedItemColor: StoryColors.textSecondary.color,
        selectedLabelStyle: StoryTextStyles.labelSmall,
        unselectedLabelStyle: StoryTextStyles.labelSmall,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
    );
  }
}
