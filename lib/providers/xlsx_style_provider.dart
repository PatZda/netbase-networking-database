import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum XlsxExportStyle {
  standard,
  dark,
  corporate,
  emerald,
  midnight,
  ocean,
  roseGold,
}

class XlsxStyleConfig {
  final XlsxExportStyle style;
  final String name;
  final String headerBgHex;
  final String headerFontHex;
  final String? bodyBgHex;
  final String bodyFontHex;

  const XlsxStyleConfig({
    required this.style,
    required this.name,
    required this.headerBgHex,
    required this.headerFontHex,
    this.bodyBgHex,
    required this.bodyFontHex,
  });

  static const List<XlsxStyleConfig> styles = [
    XlsxStyleConfig(
      style: XlsxExportStyle.standard,
      name: 'Standard Light',
      headerBgHex: '#EEEEEE',
      headerFontHex: '#000000',
      bodyBgHex: null, // White
      bodyFontHex: '#000000',
    ),
    XlsxStyleConfig(
      style: XlsxExportStyle.dark,
      name: 'Dark Mode',
      headerBgHex: '#222222',
      headerFontHex: '#FFFFFF',
      bodyBgHex: '#000000',
      bodyFontHex: '#FFFFFF',
    ),
    XlsxStyleConfig(
      style: XlsxExportStyle.corporate,
      name: 'Corporate Blue',
      headerBgHex: '#1A365D',
      headerFontHex: '#FFFFFF',
      bodyBgHex: '#EBF8FF',
      bodyFontHex: '#1A202C',
    ),
    XlsxStyleConfig(
      style: XlsxExportStyle.emerald,
      name: 'Emerald Green',
      headerBgHex: '#064E3B',
      headerFontHex: '#FFFFFF',
      bodyBgHex: '#ECFDF5',
      bodyFontHex: '#064E3B',
    ),
    XlsxStyleConfig(
      style: XlsxExportStyle.midnight,
      name: 'Midnight Purple',
      headerBgHex: '#312E81',
      headerFontHex: '#FFFFFF',
      bodyBgHex: '#EEF2FF',
      bodyFontHex: '#312E81',
    ),
    XlsxStyleConfig(
      style: XlsxExportStyle.ocean,
      name: 'Ocean Teal',
      headerBgHex: '#0F766E',
      headerFontHex: '#FFFFFF',
      bodyBgHex: '#F0FDFA',
      bodyFontHex: '#134E4A',
    ),
    XlsxStyleConfig(
      style: XlsxExportStyle.roseGold,
      name: 'Rose Gold',
      headerBgHex: '#9F1239',
      headerFontHex: '#FFFFFF',
      bodyBgHex: '#FFF1F2',
      bodyFontHex: '#881337',
    ),
  ];
}

class XlsxStyleProvider extends ChangeNotifier {
  static const String _key = 'xlsx_export_style';
  XlsxExportStyle _currentStyle = XlsxExportStyle.standard;

  XlsxExportStyle get currentStyle => _currentStyle;

  XlsxStyleConfig get currentConfig {
    return XlsxStyleConfig.styles.firstWhere((s) => s.style == _currentStyle);
  }

  XlsxStyleConfig effectiveConfig({required bool isPremium}) {
    if (isPremium) return currentConfig;
    return XlsxStyleConfig.styles.first;
  }

  XlsxStyleProvider() {
    _loadStyle();
  }

  Future<void> _loadStyle() async {
    final prefs = await SharedPreferences.getInstance();
    final savedStyleIndex = prefs.getInt(_key);
    if (savedStyleIndex != null &&
        savedStyleIndex >= 0 &&
        savedStyleIndex < XlsxExportStyle.values.length) {
      _currentStyle = XlsxExportStyle.values[savedStyleIndex];
      notifyListeners();
    }
  }

  Future<void> setStyle(XlsxExportStyle style) async {
    _currentStyle = style;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_key, style.index);
    notifyListeners();
  }
}
