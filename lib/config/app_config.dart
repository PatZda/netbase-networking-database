class AppConfig {
  static const String homepageUrl = 'https://netbase.patzdz.com/';
  static const String privacyPolicyUrl =
      'https://netbase.patzdz.com/privacy';
  static const String termsOfServiceUrl =
      'https://netbase.patzdz.com/terms';
  static const String supportEmail = 'pat.zdziabek@gmail.com';

  static const String environment = String.fromEnvironment(
    'APP_ENV',
    defaultValue: 'prod',
  );

  static bool get isDev => environment == 'dev';
  static const bool isCommunity = environment == 'community' ||
      String.fromEnvironment('FLUTTER_APP_FLAVOR') == 'community';
  static bool get isProd => !isDev && !isCommunity;
}
