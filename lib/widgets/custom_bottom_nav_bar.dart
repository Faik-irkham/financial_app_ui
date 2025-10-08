import 'package:flutter/material.dart';
import 'custom_bottom_app_bar_clipper.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: CustomBottomAppBarClipper(),
      child: BottomAppBar(
        color: Colors.white,
        elevation: 10,
        shape: const CircularNotchedRectangle(),
        notchMargin: 0,
        child: SizedBox(
          height: 70,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: <Widget>[
              _buildNavItem(Icons.home, 0),
              _buildNavItem(Icons.bar_chart, 1),
              const SizedBox(width: 50),
              _buildNavItem(Icons.pie_chart, 2),
              _buildNavItem(Icons.person, 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, int index) {
    return IconButton(
      icon: Icon(
        icon,
        color: selectedIndex == index ? const Color(0xFF208B83) : Colors.grey,
        size: 30,
      ),
      onPressed: () => onItemTapped(index),
    );
  }
}
