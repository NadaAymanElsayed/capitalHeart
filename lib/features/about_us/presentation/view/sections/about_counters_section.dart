import 'package:flutter/material.dart';

import '../../../../../core/constant/assets/assets.dart';

class AboutCountersSection extends StatelessWidget {
  const AboutCountersSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(AppAssets.bg, width: double.infinity, fit: BoxFit.cover),

        SizedBox(
          height: 500,
          width: double.infinity,
          child: Image.asset(AppAssets.hero, fit: BoxFit.contain),
        ),
      ],);
  }
}