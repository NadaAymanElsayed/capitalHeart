import 'package:flutter/material.dart';

class InfoItem extends StatelessWidget {
  final Widget icon;
  final String text;
  final Color textColor;

  const InfoItem({
    super.key,
    required this.icon,
    required this.text,
    this.textColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        icon,
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}
