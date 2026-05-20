import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'settings_screen.dart';
import 'details_screen.dart';

// First, let's create a simple Flower class
class Flower {
  final String nameKey; // Key for localized name
  final String descKey; // Key for localized description
  final String price;
  final String imageUrl;

  Flower({
    required this.nameKey,
    required this.descKey,
    required this.price,
    required this.imageUrl,
  });
}

// List of flowers (using translation keys)
final List<Flower> flowers = [
  Flower(
    nameKey: 'flower_rose_name',
    descKey: 'flower_rose_desc',
    price: '\$29.99',
    imageUrl: 'https://images.unsplash.com/photo-1561181286-d3fee7d55364?w=500',
  ),
  Flower(
    nameKey: 'flower_tulip_name',
    descKey: 'flower_tulip_desc',
    price: '\$19.99',
    imageUrl: 'assets/images/tulip.jpg',
  ),
  Flower(
    nameKey: 'flower_sunflower_name',
    descKey: 'flower_sunflower_desc',
    price: '\$24.99',
    imageUrl: 'assets/images/R.jpg',
  ),
];

class HomeScreen extends StatefulWidget {
  final void Function(ThemeMode) onThemeChange;
  final ThemeMode currentThemeMode;

  const HomeScreen({
    super.key,
    required this.onThemeChange,
    required this.currentThemeMode,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Bottom navigation bar
      bottomNavigationBar: CurvedNavigationBar(
        index: _currentIndex,
        height: 60,
        items: const [
          Icon(Icons.home, size: 30),
          Icon(Icons.settings, size: 30),
        ],
        onTap: (index) {
          setState(() {
            _currentIndex = index;
            _pageController.jumpToPage(index);
          });
        },
        color: Colors.pink,
        backgroundColor: Colors.transparent,
      ),
      // PageView allows swiping between pages (but we disable swiping)
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          _buildHomeContent(),
          SettingsScreen(
            onThemeChange: widget.onThemeChange,
            currentThemeMode: widget.currentThemeMode,
          ), // Pass the callback and current theme mode
        ],
      ),
    );
  }

  Widget _buildHomeContent() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('title').tr(),
        backgroundColor: Colors.pink,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Header section
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.transparent,
            child: Column(
              children: [
                Text(
                  'featured_flowers'.tr(),
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'picked_for_you'.tr(),
                  style: TextStyle(
                    color: widget.currentThemeMode == ThemeMode.light
                        ? const Color.fromARGB(255, 96, 24, 24)
                        : const Color.fromARGB(255, 255, 187, 187),
                  ),
                ),
              ],
            ),
          ),
          // Grid of flowers
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 columns
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.7,
              ),
              itemCount: flowers.length,
              itemBuilder: (context, index) {
                final flower = flowers[index];
                return GestureDetector(
                  onTap: () {
                    // Navigate to details when tapped
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailsScreen(flower: flower),
                      ),
                    );
                  },
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Flower image
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                          child: Image.network(
                            flower.imageUrl,
                            height: 140,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        // Flower info
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                flower.nameKey.tr(), // Localized name!
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                flower.price,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.pink,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
