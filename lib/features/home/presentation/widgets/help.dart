import 'package:flutter/material.dart';
import '../../../../core/constant/colors/app_colors.dart';

class HelpCard extends StatelessWidget {
  final String image;
  final String title;
  final String description;

  const HelpCard({
    super.key,
    required this.image,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      child: Column(
        children: [
          Image.asset(image),
          const SizedBox(height: 20),
          Container(width: 60, height: 2, color: AppColors.orange),
          const SizedBox(height: 5),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w500,
          fontFamily: 'Playfair', fontSize: 18)),
          const SizedBox(height: 5),
          Text(description, textAlign: TextAlign.center , style: TextStyle(
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w400,
            fontSize: 14
          ),),
        ],
      ),
    );
  }
}
