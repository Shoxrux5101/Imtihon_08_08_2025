import 'package:flutter/material.dart';
import 'bottom_navigation_bar.dart';
import 'bottom_navigation_bar_gradient.dart';

class BottomNavigation extends StatelessWidget {
  const BottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        BottomNavigationBarMain(),
        BottomNavigationBarGradient()
      ],
    );
  }
}
