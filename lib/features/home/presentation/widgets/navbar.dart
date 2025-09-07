import 'package:flutter/material.dart';

class NavLink extends StatelessWidget {
  final String text;
  final bool isDarkMode;
  final bool isSelected;
  final VoidCallback? onTap;

  const NavLink({
    super.key,
    required this.text,
    required this.isDarkMode,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: TextStyle(
                color: isSelected ? Colors.orange : (isDarkMode ? Colors.white : Colors.black),
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Container(
              height: 2,
              width: 40,
              color: isSelected ? Colors.orange : Colors.transparent,
            ),
          ],
        ),
      ),
    );
  }
}


