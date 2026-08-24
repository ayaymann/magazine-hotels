import 'package:flutter/material.dart';

void main() {
  runApp(const MagazineApp());
}

class MagazineApp extends StatelessWidget {
  const MagazineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Magazine Home',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const MagazineHomePage(),
    );
  }
}

class MagazineHomePage extends StatelessWidget {
  const MagazineHomePage({super.key});

  // Primary dark blue color matching the Figma mockup
  final Color primaryBlue = const Color(0xFF005FAC);

  @override
  Widget build(BuildContext context) {
    // Hotel destinations mapped to local images
    final List<Map<String, String>> hotels = [
      {'name': 'Sharm El Shikh', 'image': 'assets/images/Sharm El Shikh.png'},
      {'name': 'Alexandria', 'image': 'assets/images/Alexandria.png'},
      {'name': 'Dahab', 'image': 'assets/images/Dahab.png'},
      {'name': 'Marasy', 'image': 'assets/images/Marasy.png'},
      {'name': 'Nile', 'image': 'assets/images/Nile.png'},
      {'name': 'Aswan', 'image': 'assets/images/Aswan.png'},
      {'name': 'Hurghada', 'image': 'assets/images/Hurghada.png'},
      {'name': 'Luxor', 'image': 'assets/images/Luxor.png'},
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Top header bar
            Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: BoxDecoration(
                color: primaryBlue,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                'Available Hotels',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Main 2-column grid layout
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.75,
                ),
                itemCount: hotels.length,
                itemBuilder: (context, index) {
                  return Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      // Card background image from local assets
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          image: DecorationImage(
                            image: AssetImage(hotels[index]['image']!),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      // Location label overlay button
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: primaryBlue,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Text(
                          hotels[index]['name']!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}