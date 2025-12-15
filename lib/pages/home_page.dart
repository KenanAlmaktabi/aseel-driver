import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';
import 'OrdersPage.dart';
import 'ProfilePage.dart';
import 'TripsPage.dart';

class MainLayout extends StatelessWidget {
  final RxInt currentIndex = 0.obs;

  MainLayout({super.key});

  final List<Widget> pages = const [
    OrdersPage(),
    TripsPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Obx(() => _buildPageTransition(pages[currentIndex.value])),
      bottomNavigationBar: Obx(
            () => Container(
          decoration:  BoxDecoration(
            color: AppColors.primaryColor,
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryColor.withAlpha(80),
                blurRadius: 10,
                offset: Offset(0, -2),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: BottomNavigationBar(
              backgroundColor: AppColors.primaryColor,
              currentIndex: currentIndex.value,
              onTap: (index) {
                currentIndex.value = index;
              },
              selectedItemColor: AppColors.backgroundColor,
              unselectedItemColor: AppColors.whitColor.withAlpha(90),
              selectedFontSize: 14,
              unselectedFontSize: 12,
              type: BottomNavigationBarType.fixed,
              elevation: 0,
              items: [
                _buildBottomNavItem(Icons.list_alt, 'الطلبات'),
                _buildBottomNavItem(Icons.directions_car, 'الرحلات'),
                _buildBottomNavItem(Icons.person, 'الملف الشخصي'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  BottomNavigationBarItem _buildBottomNavItem(IconData icon, String label) {
    return BottomNavigationBarItem(
      icon: Icon(icon),
      activeIcon: ShaderMask(
        shaderCallback: (rect) {
          return LinearGradient(
            colors: [AppColors.thirdColor, AppColors.accentColor],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ).createShader(rect);
        },
        child: Icon(icon),
      ),
      label: label,
    );
  }

  Widget _buildPageTransition(Widget page) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300 ),
      child: page,
      transitionBuilder: (child, animation) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
    );
  }
}