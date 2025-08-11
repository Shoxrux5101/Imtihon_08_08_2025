import 'package:flutter/material.dart';
import 'package:untitled7/core/utils/app_colors.dart';
import 'package:untitled7/core/widgets/custom_app_bar.dart';
import '../../../core/widgets/bottom_navigation_bar/bottom_navigation.dart';
import '../widgets/home_page_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.beige,
      appBar: CustomAppBar(),
      body:  HomePageWidget(),
      bottomNavigationBar: BottomNavigation(),
    );
  }
}