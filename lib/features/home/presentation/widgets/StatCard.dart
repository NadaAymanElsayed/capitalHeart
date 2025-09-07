import 'package:flutter/material.dart';
import '../../../../core/constant/colors/app_colors.dart';
import '../../domian/entities/stat.dart';


class StatCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String description;

  const StatCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    // اللون حسب الوضع
    final Color textColor = isDark
        ? const Color.fromRGBO(255, 255, 255, 1) // أبيض في الداكن
        : const Color.fromRGBO(42, 42, 42, 1);   // غامق في الفاتح

    const Color orangeColor = Colors.orange;

    return Expanded( // مهم علشان الكروت تقعد في نفس السطر وتاخد نفس العرض
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w300,
              color: textColor,
              fontFamily: 'Roboto',
            ),
          ),
          const SizedBox(height: 10),
          Text(
            subtitle,
            style: TextStyle(
              fontFamily: 'Playfair',
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: textColor.withOpacity(0.8), // شوية شفافية
            ),
          ),
          const SizedBox(height: 10),
          Container(
            width: 40,
            height: 2,
            color: orangeColor,
          ),
          const SizedBox(height: 10),
          Text(
            description,
            style: TextStyle(
              fontFamily: 'Roboto',
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: textColor.withOpacity(0.7), // شوية شفافية
            ),
          ),
        ],
      ),
    );
  }
}


