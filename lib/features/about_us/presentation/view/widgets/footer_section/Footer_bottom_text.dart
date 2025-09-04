import 'package:flutter/material.dart';

class FooterBottomText extends StatelessWidget {
  const FooterBottomText({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Copyright by BoldThemes 2018. All rights reserved.",
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
          Text(
            "LOCATION   CONTACT US   SERVICES   BACK TO PAGE TOP",
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
