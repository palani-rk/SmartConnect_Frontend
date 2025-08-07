import 'package:flutter/material.dart';
import 'package:dynamic_color/dynamic_color.dart';

class AppTheme {
  static const Color _defaultSeedColor = Color(0xFF1976D2);

  static Future<ThemeData> getLightTheme() async {
    try {
      final corePalette = await DynamicColorPlugin.getCorePalette();
      
      if (corePalette != null) {
        return _buildTheme(
          ColorScheme.fromSeed(
            seedColor: Color(corePalette.primary.get(40)),
            brightness: Brightness.light,
          ),
        );
      }
    } catch (e) {
      // Fallback if dynamic color is not available
    }
    
    return _buildTheme(
      ColorScheme.fromSeed(
        seedColor: _defaultSeedColor,
        brightness: Brightness.light,
      ),
    );
  }

  static Future<ThemeData> getDarkTheme() async {
    try {
      final corePalette = await DynamicColorPlugin.getCorePalette();
      
      if (corePalette != null) {
        return _buildTheme(
          ColorScheme.fromSeed(
            seedColor: Color(corePalette.primary.get(80)),
            brightness: Brightness.dark,
          ),
        );
      }
    } catch (e) {
      // Fallback if dynamic color is not available
    }
    
    return _buildTheme(
      ColorScheme.fromSeed(
        seedColor: _defaultSeedColor,
        brightness: Brightness.dark,
      ),
    );
  }

  static ThemeData _buildTheme(ColorScheme colorScheme) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      
      // AppBar theme
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 1,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
      ),
      
      // Card theme
      cardTheme: CardThemeData(
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      
      // Input decoration theme
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
      ),
      
      // Elevated button theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      
      // FAB theme
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      
      // Navigation bar theme
      navigationBarTheme: NavigationBarThemeData(
        height: 80,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),
    );
  }

  // Predefined theme options
  static ThemeData professionalBlueTheme = _buildTheme(
    ColorScheme.fromSeed(
      seedColor: const Color(0xFF1976D2),
      brightness: Brightness.light,
    ),
  );

  static ThemeData professionalBlueDarkTheme = _buildTheme(
    ColorScheme.fromSeed(
      seedColor: const Color(0xFF1976D2),
      brightness: Brightness.dark,
    ),
  );

  static ThemeData modernPurpleTheme = _buildTheme(
    ColorScheme.fromSeed(
      seedColor: const Color(0xFF6A4C93),
      brightness: Brightness.light,
    ),
  );

  static ThemeData modernPurpleDarkTheme = _buildTheme(
    ColorScheme.fromSeed(
      seedColor: const Color(0xFF6A4C93),
      brightness: Brightness.dark,
    ),
  );

  static ThemeData freshGreenTheme = _buildTheme(
    ColorScheme.fromSeed(
      seedColor: const Color(0xFF4CAF50),
      brightness: Brightness.light,
    ),
  );

  static ThemeData freshGreenDarkTheme = _buildTheme(
    ColorScheme.fromSeed(
      seedColor: const Color(0xFF4CAF50),
      brightness: Brightness.dark,
    ),
  );
}