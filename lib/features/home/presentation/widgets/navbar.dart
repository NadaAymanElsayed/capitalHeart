import 'package:flutter/material.dart';

class NavLink extends StatelessWidget {
  final String text;
  final bool isDarkMode;
  final VoidCallback? onTap;

  const NavLink({super.key, required this.text, required this.isDarkMode, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: InkWell(
        onTap: onTap,
        child: Text(
          text,
          style: TextStyle(
            color: isDarkMode ? Colors.white : Colors.black,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}