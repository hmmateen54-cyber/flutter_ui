import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:mb_1/screens/banner.dart';
import 'package:mb_1/screens/cardsPage.dart';
import 'package:mb_1/screens/detailedScreens.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainMenu(),
    );
  }
}

class MainMenu extends StatefulWidget {
  const MainMenu({super.key});

  @override
  State<MainMenu> createState() => _MainMenuState();
}

class _MainMenuState extends State<MainMenu> {
  int _selectedIndex = 0;

  // Pages list
  final List<Widget> _pages = const [
    Screens(),
    ProductPage(), // Product list wala page
    ProductDetailPage(), // Details wala page
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
          child: GNav(
            gap: 8,
            backgroundColor: Colors.white,
            color: Colors.grey[600],
            activeColor: Colors.white,
            tabBackgroundColor: Colors.blue,
            padding: const EdgeInsets.all(12),
            tabs: const [
              GButton(icon: Icons.screen_lock_landscape, text: 'banner'),
              GButton(icon: Icons.list, text: 'Products'),
              GButton(icon: Icons.info, text: 'Details'),
            ],
            selectedIndex: _selectedIndex,
            onTabChange: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
          ),
        ),
      ),
    );
  }
}
