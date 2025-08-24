import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/constant/assets/assets.dart';
import '../../cubit/Hero/hero_cubit.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // الخلفية
        Image.asset(AppAssets.bg, width: double.infinity, fit: BoxFit.cover),

        // الصورة الرئيسية في الوسط
        SizedBox(
          height: 500,
          width: double.infinity,
          child: Image.asset(AppAssets.hero, fit: BoxFit.contain),
        ),

        // لو حابة تضيف أي عنصر لاحقًا، ممكن هنا Positioned
      ],
    );
  }
}

