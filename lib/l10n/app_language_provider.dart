import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppLanguage {
  english('en', 'English (US)', 'English (US)'),
  britishEnglish('en_GB', 'English (UK)', 'English (UK)'),
  polish('pl', 'Polski', 'Polish'),
  german('de', 'Deutsch', 'German'),
  austrianGerman('de_AT', 'Deutsch (Österreich)', 'German (Austria)'),
  japanese('ja', '日本語', 'Japanese'),
  korean('ko', '한국어', 'Korean'),
  arabic('ar', 'العربية', 'Arabic'),
  hindi('hi', 'हिन्दी', 'Hindi'),
  malay('ms', 'Bahasa Melayu', 'Malay'),
  indonesian('id', 'Bahasa Indonesia', 'Indonesian'),
  simplifiedChinese('zh_Hans', '简体中文', 'Chinese (Simplified)'),
  traditionalChinese('zh_Hant', '繁體中文', 'Chinese (Traditional)'),
  russian('ru', 'Русский', 'Russian'),
  ukrainian('uk', 'Українська', 'Ukrainian'),
  romanian('ro', 'Română', 'Romanian'),
  bulgarian('bg', 'Български', 'Bulgarian'),
  greek('el', 'Ελληνικά', 'Greek'),
  turkish('tr', 'Türkçe', 'Turkish'),
  serbian('sr', 'Srpski', 'Serbian'),
  albanian('sq', 'Shqip', 'Albanian'),
  spanish('es', 'Español', 'Spanish'),
  french('fr', 'Français', 'French'),
  italian('it', 'Italiano', 'Italian'),
  portuguese('pt', 'Português', 'Portuguese'),
  brazilianPortuguese('pt_BR', 'Português (Brasil)', 'Portuguese (Brazil)'),
  dutch('nl', 'Nederlands', 'Dutch'),
  czech('cs', 'Čeština', 'Czech'),
  slovak('sk', 'Slovenčina', 'Slovak'),
  hungarian('hu', 'Magyar', 'Hungarian'),
  slovenian('sl', 'Slovenščina', 'Slovenian'),
  croatian('hr', 'Hrvatski', 'Croatian'),
  lithuanian('lt', 'Lietuvių', 'Lithuanian'),
  latvian('lv', 'Latviešu', 'Latvian'),
  estonian('et', 'Eesti', 'Estonian'),
  danish('da', 'Dansk', 'Danish'),
  norwegian('nb', 'Norsk', 'Norwegian'),
  swedish('sv', 'Svenska', 'Swedish'),
  finnish('fi', 'Suomi', 'Finnish'),
  icelandic('is', 'Íslenska', 'Icelandic'),
  irish('ga', 'Gaeilge', 'Irish');

  const AppLanguage(this.code, this.label, this.englishLabel);

  final String code;
  final String label;
  final String englishLabel;

  Locale get locale {
    final parts = code.split('_');
    if (parts.length == 3) {
      return Locale.fromSubtags(
        languageCode: parts[0],
        scriptCode: parts[1],
        countryCode: parts[2],
      );
    }
    if (parts.length == 2) {
      if (parts[1].length == 4) {
        return Locale.fromSubtags(languageCode: parts[0], scriptCode: parts[1]);
      }
      return Locale(parts[0], parts[1]);
    }
    return Locale(code);
  }

  static AppLanguage? fromCode(String? code) {
    if (code == null || code.isEmpty || code == 'system') {
      return null;
    }
    for (final language in AppLanguage.values) {
      if (language.code == code) return language;
    }
    return null;
  }
}

class AppLanguageProvider extends ChangeNotifier {
  static const String _languageKey = 'app_language';

  AppLanguage? _languageOverride;

  AppLanguage? get languageOverride => _languageOverride;
  bool get followsSystem => _languageOverride == null;
  Locale? get locale => _languageOverride?.locale;

  AppLanguageProvider() {
    loadLanguage();
  }

  Future<void> loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    _languageOverride = AppLanguage.fromCode(prefs.getString(_languageKey));
    notifyListeners();
  }

  Future<void> useSystemLanguage() async {
    if (_languageOverride == null) return;

    _languageOverride = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_languageKey);
    notifyListeners();
  }

  Future<void> setLanguage(AppLanguage language) async {
    if (_languageOverride == language) return;

    _languageOverride = language;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, language.code);
    notifyListeners();
  }
}
