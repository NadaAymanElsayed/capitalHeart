import 'package:flutter/material.dart';
import '../../../../core/constant/colors/app_colors.dart';
import '../../domian/entities/stat.dart';


class StatCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String description;

  const StatCard({
    required this.title,
    required this.subtitle,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color textColor = isDark ? Colors.white : Colors.black;
    const Color orangeColor = Colors.orange;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: textColor.withOpacity(0.8),
          ),
        ),
        const SizedBox(height: 20),
        Container(
          width: 60,
          height: 2,
          color: orangeColor,
        ),
        const SizedBox(height: 20),
        Text(
          description,
          style: TextStyle(
            fontSize: 12,
            color: textColor.withOpacity(0.7),
          ),
        ),
      ],
    );
  }
}
