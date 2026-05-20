import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../widgets/app_text_field.dart';
import '../widgets/primary_button.dart';
import 'login_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  // Controllers for all form fields
  final _fullNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _termsAccepted = false;
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  void _handleSignup() {
    // Check if terms are accepted
    if (!_termsAccepted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please accept terms and conditions')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Simulate sending OTP
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _isLoading = false;
      });

      // Show OTP sent message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('OTP sent to ${_phoneController.text}')),
      );

      // Go back to login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'signup'.tr(),
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),

            // Full Name
            AppTextField(
              label: 'full_name'.tr(),
              hint: 'John Doe',
              controller: _fullNameController,
              prefixIcon: Icons.person,
            ),
            const SizedBox(height: 16),

            // Phone
            AppTextField(
              label: 'phone'.tr(),
              hint: '05XXXXXXXX',
              controller: _phoneController,
              prefixIcon: Icons.phone,
            ),
            const SizedBox(height: 16),

            // Email
            AppTextField(
              label: 'email'.tr(),
              hint: 'email@example.com',
              controller: _emailController,
              prefixIcon: Icons.email,
            ),
            const SizedBox(height: 16),

            // Password
            AppTextField(
              label: 'password'.tr(),
              hint: '********',
              obscureText: _obscurePassword,
              controller: _passwordController,
              prefixIcon: Icons.lock,
            ),
            const SizedBox(height: 16),

            // Confirm Password
            AppTextField(
              label: 'confirm_password'.tr(),
              hint: '********',
              obscureText: _obscureConfirmPassword,
              controller: _confirmPasswordController,
              prefixIcon: Icons.lock_outline,
            ),
            const SizedBox(height: 16),

            // Terms Checkbox
            Row(
              children: [
                Checkbox(
                  value: _termsAccepted,
                  onChanged: (value) {
                    setState(() {
                      _termsAccepted = value ?? false;
                    });
                  },
                  activeColor: Colors.pink,
                ),
                Expanded(child: Text('terms'.tr())),
              ],
            ),
            const SizedBox(height: 24),

            // Send OTP Button
            PrimaryButton(
              text: 'send_otp'.tr(),
              onPressed: _handleSignup,
              isLoading: _isLoading,
            ),
            const SizedBox(height: 16),

            // Link back to login
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Already have an account? "),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    'login'.tr(),
                    style: const TextStyle(color: Colors.pink),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
