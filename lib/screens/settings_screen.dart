import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
//import 'home_screen.dart';

class SettingsScreen extends StatefulWidget {
  static const routeName = '/settings';
  final void Function(ThemeMode) onThemeChange;
  final ThemeMode currentThemeMode;

  const SettingsScreen({
    super.key,
    required this.onThemeChange,
    required this.currentThemeMode,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isDarkMode = false;
  String _currentLanguage = 'en';

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isDarkMode = prefs.getBool('darkMode') ?? false;
      _currentLanguage = prefs.getString('language') ?? 'en';
    });
  }

  Future<void> _toggleDarkMode(bool value) async {
    setState(() {
      _isDarkMode = value;
    });

    // Call the callback to update the theme immediately
    widget.onThemeChange(value ? ThemeMode.dark : ThemeMode.light);

    // Optionally, save to SharedPreferences if you want to remember the choice
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('darkMode', value);
  }

  Future<void> _changeLanguage(String languageCode) async {
    setState(() {
      _currentLanguage = languageCode;
    });

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', languageCode);

    // Change the language
    await context.setLocale(Locale(languageCode));

    // Refresh the screen
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('settings'.tr()),
        backgroundColor: Colors.pink,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Dark Mode Toggle
            Card(
              child: SwitchListTile(
                title: Text('dark_mode'.tr()),
                subtitle: Text(_isDarkMode ? 'Enabled' : 'Disabled'),
                value: _isDarkMode,
                onChanged: _toggleDarkMode,
                secondary: Icon(
                  _isDarkMode ? Icons.dark_mode : Icons.light_mode,
                  color: Colors.pink,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Language Selection
            Card(
              child: ExpansionTile(
                title: Text('change_language'.tr()),
                subtitle: Text(
                  _currentLanguage == 'en' ? 'English' : 'العربية',
                ),
                leading: const Icon(Icons.language, color: Colors.pink),
                children: [
                  ListTile(
                    title: const Text('English'),
                    trailing: _currentLanguage == 'en'
                        ? const Icon(Icons.check, color: Colors.pink)
                        : null,
                    onTap: () => _changeLanguage('en'),
                  ),
                  ListTile(
                    title: const Text('العربية'),
                    trailing: _currentLanguage == 'ar'
                        ? const Icon(Icons.check, color: Colors.pink)
                        : null,
                    onTap: () => _changeLanguage('ar'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SettingsScreenSimple extends StatelessWidget {
  final void Function(ThemeMode) onThemeChange;
  final ThemeMode currentThemeMode;

  const SettingsScreenSimple({
    super.key,
    required this.onThemeChange,
    required this.currentThemeMode,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Settings')),
      body: ListTile(
        title: Text('Dark Mode'),
        trailing: Switch(
          value: currentThemeMode == ThemeMode.dark,
          onChanged: (bool value) {
            onThemeChange(value ? ThemeMode.dark : ThemeMode.light);
          },
        ),
      ),
    );
  }
}

// Example usage:
 //Navigator.push(
   //context,
//    MaterialPageRoute(
//      builder: (context) => SettingsScreen(
//        onThemeChange: updateTheme,
//        currentThemeMode: _themeMode,
//      ),
//    ),
//  );
