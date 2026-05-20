import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../widgets/app_text_field.dart';
import '../widgets/primary_button.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Create controllers to read what user types
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  
  bool _isLoading = false;

  void _handleLogin() {
    // In a real app, you'd check credentials here
    // For this project, we just simulate a delay then go to home

    setState(() {
      _isLoading = true; // Show loading spinner
    });

    // Simulate network request (2 seconds)
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _isLoading = false;
      });

      // Navigate to home screen
      Navigator.pushReplacementNamed(context, '/home');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.pink , Colors.white],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Spacer(), // Push content to center
                // Logo
                const Icon(Icons.local_florist, size: 80, color: Colors.pink),
                const SizedBox(height: 20),

                // Welcome text (translated)
                Text(
                  'welcome'.tr(),
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 40),

                // Phone field
                AppTextField(
                  label: 'phone'.tr(),
                  hint: '05XXXXXXXX',
                  controller: _phoneController,
                  prefixIcon: Icons.phone,
                ),
                const SizedBox(height: 20),

                // Password field
                AppTextField(
                  label: 'password'.tr(),
                  hint: '********',
                  obscureText: true,
                  controller: _passwordController,
                  prefixIcon: Icons.lock,
                ),
                const SizedBox(height: 30),

                // Login button
                PrimaryButton(
                  text: 'login'.tr(),
                  onPressed: _handleLogin,
                  isLoading: _isLoading,
                ),
                const SizedBox(height: 20),

                // Link to signup
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an account? "),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SignupScreen(),
                          ),
                        );
                      },
                      child: Text(
                        'signup'.tr(),
                        style: const TextStyle(color: Colors.pink),
                      ),
                    ),
                  ],
                ),

                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
