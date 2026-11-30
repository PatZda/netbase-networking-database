import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:netbase/providers/theme_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    // Reset SharedPreferences for each test
    SharedPreferences.setMockInitialValues({});
  });

  test('default theme mode is dark on first run', () async {
    SharedPreferences.setMockInitialValues({});
    final provider = ThemeProvider();
    // loadThemeMode is called in the constructor; wait for it
    await Future<void>.delayed(Duration.zero);
    expect(provider.themeMode, ThemeMode.dark);
  });

  test('loads persisted theme mode from SharedPreferences', () async {
    SharedPreferences.setMockInitialValues({
      'theme_mode': 'light',
    });
    final provider = ThemeProvider();
    await Future<void>.delayed(Duration.zero);
    expect(provider.themeMode, ThemeMode.light);
  });

  test('loads system theme mode from SharedPreferences', () async {
    SharedPreferences.setMockInitialValues({
      'theme_mode': 'system',
    });
    final provider = ThemeProvider();
    await Future<void>.delayed(Duration.zero);
    expect(provider.themeMode, ThemeMode.system);
  });

  test('toggleTheme switches from light to dark', () async {
    SharedPreferences.setMockInitialValues({
      'theme_mode': 'light',
    });
    final provider = ThemeProvider();
    await Future<void>.delayed(Duration.zero);
    expect(provider.themeMode, ThemeMode.light);

    await provider.toggleTheme();
    expect(provider.themeMode, ThemeMode.dark);
  });

  test('toggleTheme switches from dark to light', () async {
    SharedPreferences.setMockInitialValues({
      'theme_mode': 'dark',
    });
    final provider = ThemeProvider();
    await Future<void>.delayed(Duration.zero);
    expect(provider.themeMode, ThemeMode.dark);

    await provider.toggleTheme();
    expect(provider.themeMode, ThemeMode.light);
  });

  test('setThemeMode persists to SharedPreferences', () async {
    SharedPreferences.setMockInitialValues({});
    final provider = ThemeProvider();
    await Future<void>.delayed(Duration.zero);

    await provider.setThemeMode(ThemeMode.light);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('theme_mode'), 'light');
  });

  test('isDarkMode returns correct value', () async {
    SharedPreferences.setMockInitialValues({
      'theme_mode': 'dark',
    });
    final provider = ThemeProvider();
    await Future<void>.delayed(Duration.zero);
    expect(provider.isDarkMode, true);
    expect(provider.isLightMode, false);
    expect(provider.isSystemMode, false);
  });

  test('isLightMode returns correct value', () async {
    SharedPreferences.setMockInitialValues({
      'theme_mode': 'light',
    });
    final provider = ThemeProvider();
    await Future<void>.delayed(Duration.zero);
    expect(provider.isDarkMode, false);
    expect(provider.isLightMode, true);
    expect(provider.isSystemMode, false);
  });

  test('isSystemMode returns correct value', () async {
    SharedPreferences.setMockInitialValues({
      'theme_mode': 'system',
    });
    final provider = ThemeProvider();
    await Future<void>.delayed(Duration.zero);
    expect(provider.isDarkMode, false);
    expect(provider.isLightMode, false);
    expect(provider.isSystemMode, true);
  });

  test('lightTheme and darkTheme static getters return valid themes', () {
    final light = ThemeProvider.lightTheme;
    expect(light.brightness, Brightness.light);
    expect(light.useMaterial3, true);

    final dark = ThemeProvider.darkTheme;
    expect(dark.brightness, Brightness.dark);
    expect(dark.useMaterial3, true);
  });
}
