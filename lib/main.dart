// Import the packages we need
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/splash_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

// main() function - this is where EVERY Flutter app starts
// The 'async' means it can wait for things (like loading preferences)
void main() async {
  // This ensures Flutter is ready before we do anything
  WidgetsFlutterBinding.ensureInitialized();

  // This prepares the translation system
  await EasyLocalization.ensureInitialized();

  // This runs the app with translation support
  runApp(
    EasyLocalization(
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
      ], // English and Arabic
      path: 'assets/translations', // Where our translation files are
      fallbackLocale: const Locale('en'), // Use English if something is missing
      child: const MyApp(), // Our main app widget
    ),
  );
}

// MyApp is a StatefulWidget (it can change after building)
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  @override
  void initState() {
    super.initState();
    _loadThemePreference();
  }

  Future<void> _loadThemePreference() async {
    final prefs = await SharedPreferences.getInstance();
    final isDarkMode = prefs.getBool('darkMode') ?? false;
    setState(() {
      _themeMode = isDarkMode ? ThemeMode.dark : ThemeMode.light;
    });
  }

  void updateTheme(ThemeMode mode) {
    setState(() {
      _themeMode = mode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // These 3 lines are for translation
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,

      title: 'Flower Shop',
      debugShowCheckedModeBanner: false, // Removes the debug banner
      // Light mode theme (colors, fonts, etc.)
      theme: ThemeData(
        primaryColor: Colors.pink, // Main color of the app
        colorScheme: ColorScheme.light(primary: Colors.pink),
      ),

      // Dark mode theme
      darkTheme: ThemeData(
        primaryColor: Colors.pink,
        colorScheme: ColorScheme.dark(
          primary: const Color.fromARGB(255, 255, 174, 201),
        ),
      ),

      themeMode: _themeMode, // Start with light mode
      home: const SplashScreen(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => HomeScreen(
          onThemeChange: updateTheme,
          currentThemeMode: _themeMode,
        ),
        SettingsScreen.routeName: (context) => SettingsScreen(
          onThemeChange: updateTheme,
          currentThemeMode: _themeMode,
        ),
      },
    );
  }
}
