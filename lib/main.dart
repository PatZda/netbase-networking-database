import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:flutter/foundation.dart';
import 'config/app_config.dart';
import 'l10n/app_language_provider.dart';
import 'l10n/app_strings.dart';
import 'providers/theme_provider.dart';
import 'providers/contacts_provider.dart';
import 'providers/xlsx_style_provider.dart';
import 'providers/premium_provider.dart';
import 'screens/home_screen.dart';
import 'screens/add_contact_screen.dart';
import 'screens/tags_screen.dart';
import 'screens/settings_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock orientation to portrait only
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Initialize sqflite for web/desktop platforms
  if (kIsWeb ||
      defaultTargetPlatform == TargetPlatform.windows ||
      defaultTargetPlatform == TargetPlatform.linux ||
      defaultTargetPlatform == TargetPlatform.macOS) {
    databaseFactory = databaseFactoryFfi;
  }

  runApp(const NetBaseApp());
}

class NetBaseApp extends StatelessWidget {
  const NetBaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AppLanguageProvider()),
        ChangeNotifierProvider(create: (_) => ContactsProvider()),
        ChangeNotifierProvider(create: (_) => XlsxStyleProvider()),
        ChangeNotifierProvider(create: (_) => PremiumProvider()),
      ],
      child: Consumer3<ThemeProvider, AppLanguageProvider, PremiumProvider>(
        builder:
            (context, themeProvider, languageProvider, premiumProvider, child) {
          final contactsProvider = context.read<ContactsProvider>();
          final allowDrive = !AppConfig.isCommunity && premiumProvider.isPremium;
          if (contactsProvider.googleDriveAllowed != allowDrive) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              contactsProvider.setGoogleDriveAllowed(allowDrive);
            });
          }

          return MaterialApp(
            title: 'NetBase',
            debugShowCheckedModeBanner: false,
            locale: languageProvider.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            theme: ThemeProvider.lightTheme,
            darkTheme: ThemeProvider.darkTheme,
            themeMode: themeProvider.themeMode,
            home: const MainScreen(),
          );
        },
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const AddContactScreen(),
    const TagsScreen(),
    const SettingsScreen(),
  ];

  double _bottomNavigationFontSize(
    BuildContext context,
    List<String> labels,
  ) {
    final longestLabel = labels.fold<int>(
      0,
      (length, label) => label.length > length ? label.length : length,
    );

    final baseSize = switch (longestLabel) {
      <= 8 => 12.0,
      <= 12 => 11.0,
      <= 16 => 10.0,
      <= 20 => 9.0,
      _ => 8.0,
    };

    final width = MediaQuery.sizeOf(context).width;
    return width < 380 ? (baseSize - 0.5).clamp(8.0, 12.0) : baseSize;
  }

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
      final contactsProvider =
          Provider.of<ContactsProvider>(context, listen: false);

      await themeProvider.loadThemeMode();
      await contactsProvider.initialize();
    } catch (e) {
      debugPrint('Error initializing app: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = context.l10n;
    final navigationLabels = [s.home, s.addContact, s.tags, s.settings];
    final navigationFontSize = _bottomNavigationFontSize(
      context,
      navigationLabels,
    );

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_outlined),
            activeIcon: const Icon(Icons.home),
            label: navigationLabels[0],
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person_add_outlined),
            activeIcon: const Icon(Icons.person_add),
            label: navigationLabels[1],
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.local_offer_outlined),
            activeIcon: const Icon(Icons.local_offer),
            label: navigationLabels[2],
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.settings_outlined),
            activeIcon: const Icon(Icons.settings),
            label: navigationLabels[3],
          ),
        ],
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor:
            Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
        backgroundColor:
            Theme.of(context).bottomNavigationBarTheme.backgroundColor,
        elevation: 8,
        selectedFontSize: navigationFontSize,
        unselectedFontSize: navigationFontSize,
        selectedLabelStyle: TextStyle(fontSize: navigationFontSize),
        unselectedLabelStyle: TextStyle(fontSize: navigationFontSize),
      ),
    );
  }
}
