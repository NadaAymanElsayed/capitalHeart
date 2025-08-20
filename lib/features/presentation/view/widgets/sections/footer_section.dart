
import 'package:flutter/material.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      color: Colors.orange,
      child: const Center(
        child: Text(
          "© 2025 My Website - All rights reserved",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}