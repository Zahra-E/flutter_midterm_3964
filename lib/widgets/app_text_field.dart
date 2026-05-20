import 'package:flutter/material.dart';

// This is a custom text field we can reuse
// Instead of writing the same code 10 times, we write it once here
class AppTextField extends StatelessWidget {
  // These are parameters we can pass when using this widget
  final String label; // The label text (e.g., "Email")
  final String hint; // Hint text (e.g., "Enter your email")
  final bool obscureText; // For passwords (hides text)
  final TextEditingController? controller; // To get the typed text
  final IconData? prefixIcon; // Icon at the start (e.g., email icon)

  const AppTextField({
    super.key,
    required this.label,
    required this.hint,
    this.obscureText = false,
    this.controller,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.pink, width: 2),
        ),
      ),
    );
  }
}
