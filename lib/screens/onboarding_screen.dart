import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      // List of slides to show
      pages: [
        // Slide 1
        PageViewModel(
          title: "Fresh Flowers",
          body: "Get the freshest flowers delivered to your doorstep",
          image: const Center(
            child: Icon(Icons.local_florist, size: 150, color: Colors.pink),
          ),
        ),
        // Slide 2
        PageViewModel(
          title: "Beautiful Bouquets",
          body: "Handcrafted bouquets for every occasion",
          image: const Center(
            child: Icon(Icons.celebration, size: 150, color: Colors.pink),
          ),
        ),
        // Slide 3
        PageViewModel(
          title: "Fast Delivery",
          body: "Same day delivery available",
          image: const Center(
            child: Icon(Icons.delivery_dining, size: 150, color: Colors.pink),
          ),
        ),
      ],

      // What happens when user presses "Done" on last slide
      onDone: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginScreen()),
        );
      },

      // What happens when user presses "Skip"
      onSkip: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginScreen()),
        );
      },

      showSkipButton: true, // Show skip button
      skip: const Text("Skip"),
      next: const Icon(Icons.arrow_forward),
      done: const Text(
        "Get Started",
        style: TextStyle(fontWeight: FontWeight.bold),
      ),

      // Style for the dots at the bottom
      dotsDecorator: DotsDecorator(
        size: const Size.square(10),
        activeSize: const Size(20, 10),
        activeColor: Colors.pink,
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
      ),
    );
  }
}
