import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:mobile_app/features/compare/screens/compare_screen.dart';

import 'package:mobile_app/features/explore/screens/explore_screen.dart';
import 'package:mobile_app/features/home/screens/home_screen.dart';
import 'package:mobile_app/features/profile/screens/profile_screen.dart';
import 'package:mobile_app/features/saved/screens/saved_screen.dart';

class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int currentIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    ExploreScreen(),
    CompareScreen(),
    SavedScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[currentIndex],

      bottomNavigationBar: Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            child: GNav(
              selectedIndex: currentIndex,

              onTabChange: (index) {
                setState(() {
                  currentIndex = index;
                });
              },

              color: Theme.of(context).colorScheme.onSurface,
              activeColor: Theme.of(context).colorScheme.primaryContainer,

              tabBackgroundColor: Theme.of(context).colorScheme.onPrimaryFixed,

              gap: 5,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),

              textStyle: Theme.of(context).textTheme.titleMedium!.copyWith(
                color: Theme.of(context).colorScheme.primaryContainer,
              ),

              iconSize: 26,

              tabs: const [
                GButton(icon: Icons.home, text: 'Home'),
                GButton(icon: Icons.explore_outlined, text: 'Explore'),
                GButton(icon: Icons.compare_arrows_outlined, text: 'Compare'),
                GButton(icon: Icons.bookmark_outline, text: 'Saved'),
                GButton(icon: Icons.person_outline, text: 'Profile'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
