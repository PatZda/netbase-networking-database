import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  static const String _themeKey = 'theme_mode';
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  bool get isLightMode => _themeMode == ThemeMode.light;
  bool get isSystemMode => _themeMode == ThemeMode.system;

  ThemeProvider() {
    loadThemeMode();
  }

  Future<void> loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final themeModeString = prefs.getString(_themeKey);
    if (themeModeString == null) {
      // First run: default to dark mode and persist the choice
      _themeMode = ThemeMode.dark;
      await prefs.setString(_themeKey, _getStringFromThemeMode(_themeMode));
    } else {
      _themeMode = _getThemeModeFromString(themeModeString);
    }
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, _getStringFromThemeMode(mode));
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    final newMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    await setThemeMode(newMode);
  }

  ThemeMode _getThemeModeFromString(String mode) {
    switch (mode) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  String _getStringFromThemeMode(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      default:
        return 'system';
    }
  }

  // Apple-style light theme
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF063334),
        brightness: Brightness.light,
      ),
      primaryColor: const Color(0xFF063334), // Dark Green
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: Color(0xFF063334),
      ),
      scaffoldBackgroundColor: const Color(0xFFF2F2F7), // iOS Light Gray
      cardColor: Colors.white,
      dividerColor: const Color(0xFFE5E5EA),

      // AppBar theme
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFF2F2F7),
        foregroundColor: Color(0xFF000000),
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Color(0xFF000000),
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
      ),

      // Card theme
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      ),

      // List tile theme
      listTileTheme: const ListTileThemeData(
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),

      // Bottom navigation bar theme
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Color(0xFFF2F2F7),
        selectedItemColor: Color(0xFF063334),
        unselectedItemColor: Color(0xFF8E8E93),
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),

      // Text theme
      textTheme: const TextTheme(
        displayLarge:
            TextStyle(color: Color(0xFF000000), fontWeight: FontWeight.bold),
        displayMedium:
            TextStyle(color: Color(0xFF000000), fontWeight: FontWeight.bold),
        displaySmall:
            TextStyle(color: Color(0xFF000000), fontWeight: FontWeight.bold),
        headlineLarge:
            TextStyle(color: Color(0xFF000000), fontWeight: FontWeight.w600),
        headlineMedium:
            TextStyle(color: Color(0xFF000000), fontWeight: FontWeight.w600),
        headlineSmall:
            TextStyle(color: Color(0xFF000000), fontWeight: FontWeight.w600),
        titleLarge:
            TextStyle(color: Color(0xFF000000), fontWeight: FontWeight.w600),
        titleMedium:
            TextStyle(color: Color(0xFF000000), fontWeight: FontWeight.w500),
        titleSmall:
            TextStyle(color: Color(0xFF000000), fontWeight: FontWeight.w500),
        bodyLarge: TextStyle(color: Color(0xFF000000)),
        bodyMedium: TextStyle(color: Color(0xFF000000)),
        bodySmall: TextStyle(color: Color(0xFF8E8E93)),
        labelLarge:
            TextStyle(color: Color(0xFF063334), fontWeight: FontWeight.w500),
        labelMedium: TextStyle(color: Color(0xFF8E8E93)),
        labelSmall: TextStyle(color: Color(0xFF8E8E93)),
      ),

      // Input decoration theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE5E5EA)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE5E5EA)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF063334), width: 2),
        ),
        // Label idle gray, floating/active primary
        labelStyle: const TextStyle(color: Color(0xFF8E8E93)),
        floatingLabelStyle: const TextStyle(color: Color(0xFF063334)),
        hintStyle: const TextStyle(color: Color(0xFF8E8E93)),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),

      // Elevated button theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF063334),
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),

      // Text button theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: Color(0xFF063334),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),

      // Switch theme
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return Colors.white;
            }
            return Colors.grey;
          },
        ),
        trackColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return const Color(0xFF063334);
            }
            return Colors.grey.withValues(alpha: 0.3);
          },
        ),
      ),

      // Floating action button theme
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Color(0xFFFFD60A), // iOS Yellow accent
        foregroundColor: Color(0xFF000000),
        elevation: 4,
      ),

      // Icon theme
      iconTheme: const IconThemeData(
        color: Color(0xFF8E8E93),
        size: 24,
      ),

      // Primary icon theme
      primaryIconTheme: const IconThemeData(
        color: Color(0xFF063334),
        size: 24,
      ),
    );
  }

  // Apple-style dark theme
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFFC8F366),
        brightness: Brightness.dark,
      ),
      primaryColor: const Color(0xFFC8F366), // Green
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: Color(0xFFC8F366),
      ),
      scaffoldBackgroundColor: const Color(0xFF000000), // iOS Black
      cardColor: const Color(0xFF1C1C1E), // iOS Dark Gray
      dividerColor: const Color(0xFF38383A),

      // AppBar theme
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF000000),
        foregroundColor: Color(0xFFFFFFFF),
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Color(0xFFFFFFFF),
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
      ),

      // Card theme
      cardTheme: CardThemeData(
        color: const Color(0xFF1C1C1E),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      ),

      // List tile theme
      listTileTheme: const ListTileThemeData(
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),

      // Bottom navigation bar theme
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Color(0xFF000000),
        selectedItemColor: Color(0xFFC8F366),
        unselectedItemColor: Color(0xFF8E8E93),
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),

      // Text theme
      textTheme: const TextTheme(
        displayLarge:
            TextStyle(color: Color(0xFFFFFFFF), fontWeight: FontWeight.bold),
        displayMedium:
            TextStyle(color: Color(0xFFFFFFFF), fontWeight: FontWeight.bold),
        displaySmall:
            TextStyle(color: Color(0xFFFFFFFF), fontWeight: FontWeight.bold),
        headlineLarge:
            TextStyle(color: Color(0xFFFFFFFF), fontWeight: FontWeight.w600),
        headlineMedium:
            TextStyle(color: Color(0xFFFFFFFF), fontWeight: FontWeight.w600),
        headlineSmall:
            TextStyle(color: Color(0xFFFFFFFF), fontWeight: FontWeight.w600),
        titleLarge:
            TextStyle(color: Color(0xFFFFFFFF), fontWeight: FontWeight.w600),
        titleMedium:
            TextStyle(color: Color(0xFFFFFFFF), fontWeight: FontWeight.w500),
        titleSmall:
            TextStyle(color: Color(0xFFFFFFFF), fontWeight: FontWeight.w500),
        bodyLarge: TextStyle(color: Color(0xFFFFFFFF)),
        bodyMedium: TextStyle(color: Color(0xFFFFFFFF)),
        bodySmall: TextStyle(color: Color(0xFF8E8E93)),
        labelLarge:
            TextStyle(color: Color(0xFFC8F366), fontWeight: FontWeight.w500),
        labelMedium: TextStyle(color: Color(0xFF8E8E93)),
        labelSmall: TextStyle(color: Color(0xFF8E8E93)),
      ),

      // Input decoration theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF1C1C1E),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF38383A)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF38383A)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFC8F366), width: 2),
        ),
        // Label idle gray, floating/active primary
        labelStyle: const TextStyle(color: Color(0xFF8E8E93)),
        floatingLabelStyle: const TextStyle(color: Color(0xFFC8F366)),
        hintStyle: const TextStyle(color: Color(0xFF8E8E93)),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),

      // Elevated button theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFC8F366),
          foregroundColor: Colors.black,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),

      // Text button theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),

      // Switch theme
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return Colors.black;
            }
            return Colors.grey;
          },
        ),
        trackColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return const Color(0xFFC8F366);
            }
            return Colors.grey.withValues(alpha: 0.3);
          },
        ),
      ),

      // Floating action button theme
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Color(0xFFFFD60A), // iOS Yellow accent
        foregroundColor: Color(0xFF000000),
        elevation: 4,
      ),

      // Icon theme
      iconTheme: const IconThemeData(
        color: Color(0xFF8E8E93),
        size: 24,
      ),

      // Primary icon theme
      primaryIconTheme: const IconThemeData(
        color: Color(0xFFC8F366),
        size: 24,
      ),
    );
  }
}
