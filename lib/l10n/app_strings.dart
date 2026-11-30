import 'package:flutter/widgets.dart';

import 'generated/app_localizations.dart';
import 'generated/app_localizations_en.dart';

export 'generated/app_localizations.dart';

typedef AppStrings = AppLocalizations;

extension AppStringsContext on BuildContext {
  AppLocalizations get l10n {
    try {
      return AppLocalizations.of(this);
    } catch (_) {
      return AppLocalizationsEn();
    }
  }

  AppLocalizations get l10nRead => l10n;
}

extension AppLocalizationsHelpers on AppLocalizations {
  String displayCategoryName(String id, String fallback) {
    switch (id) {
      case 'personal':
        return categoryPersonal;
      case 'work':
        return categoryWork;
      case 'family':
        return categoryFamily;
      case 'friends':
        return categoryFriends;
      case 'business':
        return categoryBusiness;
      default:
        return fallback;
    }
  }

  String xlsxStyleName(String styleName) {
    switch (styleName) {
      case 'Standard Light':
        return xlsxStyleStandardLight;
      case 'Dark Mode':
        return xlsxStyleDarkMode;
      case 'Corporate Blue':
        return xlsxStyleCorporateBlue;
      case 'Emerald Green':
        return xlsxStyleEmeraldGreen;
      case 'Midnight Purple':
        return xlsxStyleMidnightPurple;
      case 'Ocean Teal':
        return xlsxStyleOceanTeal;
      case 'Rose Gold':
        return xlsxStyleRoseGold;
      default:
        return styleName;
    }
  }
}
