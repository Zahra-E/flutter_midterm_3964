import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'onboarding_screen.dart';
import 'login_screen.dart';

// StatefulWidget because we need to wait 3 seconds then navigate
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // This runs when the screen first appears
  @override
  void initState() {
    super.initState();
    _checkFirstLaunch(); // Call our function
  }

  // This function waits 3 seconds, then decides where to go
  Future<void> _checkFirstLaunch() async {
    // Wait 3 seconds
    await Future.delayed(const Duration(seconds: 3));

    // Get saved preferences (like a tiny database on the phone)
    final prefs = await SharedPreferences.getInstance();

    // Check if this is first time opening the app
    // If 'isFirstTime' doesn't exist, default to true
    final isFirstTime = prefs.getBool('isFirstTime') ?? true;

    if (isFirstTime) {
      // First time: save that we've shown onboarding, then go to onboarding
      await prefs.setBool('isFirstTime', false);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const OnboardingScreen()),
      );
    } else {
      // Not first time: go directly to login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Gradient background (colors that blend)
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.pink.shade400, Colors.purple.shade400],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // This is where you'd put your logo
              // For now, we use an icon
              const Icon(Icons.local_florist, size: 100, color: Colors.white),
              const SizedBox(height: 20), // Space between icon and text
              const Text(
                'Flower Shop',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Fresh flowers delivered with love',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.9),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
