import 'package:flutter/material.dart';

class BottomMenu extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomMenu({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      margin: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xff1B222B),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(
            index: 0,
            icon: Icons.directions_car_filled,
            label: "Rides",
          ),
          _navItem(
            index: 1,
            icon: Icons.home,
            label: "Home",
          ),
          _navItem(
            index: 2,
            icon: Icons.settings,
            label: "Settings",
          ),
        ],
      ),
    );
  }

  Widget _navItem({required int index, required IconData icon, required String label}) {
    final bool selected = index == currentIndex;

    return GestureDetector(
      onTap: () => onTap(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              color: selected ? const Color(0xffBCEF02) : const Color(0xff626459),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 32,
              color: selected ? Colors.black : Colors.white,
            ),
          ),
          const SizedBox(height: 5),
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 250),
            style: TextStyle(
              color: selected ? const Color(0xffBCEF02) : Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w800,
            ),
            child: Text(label),
          ),
        ],
      ),
    );
  }
}

