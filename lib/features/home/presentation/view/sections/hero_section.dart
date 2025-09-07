import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/constant/assets/assets.dart';
import '../../../../../core/constant/colors/app_colors.dart';
import '../../cubit/Hero/hero_cubit.dart';

import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;
    final height = MediaQuery.of(context).size.height;

    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        children: [
          // الخلفية
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppAssets.hero),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(
            color: Colors.black.withOpacity(0.6),
          ),
          // المحتوى
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(
                  left: isMobile ? 20.w : 130.w,
                  right: isMobile ? 20.w : 120.w,
                  top: 80.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 80.h),
                  Text(
                    "GREAT PRACTICE MEANS GREAT HEALTH CARE",
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 20.sp,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w400,
                      letterSpacing: 1.5,
                    ),
                  ),
                  SizedBox(height: 10.h),

                  // النص الكبير القابل للـ wrap على الموبايل
                  isMobile
                      ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Capital Heart care",
                        style: TextStyle(
                          fontSize: 40.sp,
                          fontFamily: 'Playfair',
                          fontWeight: FontWeight.w800,
                          color: AppColors.orange,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        "in numbers",
                        style: TextStyle(
                          fontSize: 40.sp,
                          fontFamily: 'Playfair',
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  )
                      : Row(
                    children: [
                      Text(
                        "Capital Heart care",
                        style: TextStyle(
                          fontSize: 60.sp,
                          fontFamily: 'Playfair',
                          fontWeight: FontWeight.w800,
                          color: AppColors.orange,
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Text(
                        "in numbers",
                        style: TextStyle(
                          fontSize: 60.sp,
                          fontFamily: 'Playfair',
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20.h),
                  const Text(
                    "Dramatically target high-payoff intellectual capital for customized technologies.\n"
                        "Objectively leverage existing core competencies.",
                    style: TextStyle(
                      fontSize: 20,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w400,
                      color: Colors.white70,
                      height: 1.5,
                    ),
                  ),
                  SizedBox(height: 50.h),

                  // الـ 4 صور مع النصوص
                  isMobile
                      ? Wrap(
                    spacing: 20.w,
                    runSpacing: 20.h,
                    alignment: WrapAlignment.center,
                    children: const [
                      InfoItem(
                        imagePath: AppAssets.frame1,
                        title: "HEALTH SUCCESS",
                        description:
                        "Progressively maintain extensive\ninfomediaries via extensible\nniches.",
                      ),
                      InfoItem(
                        imagePath: AppAssets.frame2,
                        title: "OPERATING SUCCESS",
                        description: "Quickly maximize timely \ndeliverables.",
                      ),
                      InfoItem(
                        imagePath: AppAssets.frame3,
                        title: "DIAGNOSTIC EFFICIENCY",
                        description: "Seamlessly exploit \nworldwide products.",
                      ),
                      InfoItem(
                        imagePath: AppAssets.frame4,
                        title: "CERTIFIED CARE",
                        description:
                        "Professionally grow \ncross-platform ideas.",
                      ),
                    ],
                  )
                      : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Expanded(
                        child: InfoItem(
                          imagePath: AppAssets.frame1,
                          title: "HEALTH SUCCESS",
                          description:
                          "Holisticly unleash \nrevolutionary initiatives.",
                        ),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: InfoItem(
                          imagePath: AppAssets.frame2,
                          title: "OPERATING SUCCESS",
                          description: "Quickly maximize timely \ndeliverables.",
                        ),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: InfoItem(
                          imagePath: AppAssets.frame3,
                          title: "DIAGNOSTIC EFFICIENCY",
                          description: "Seamlessly exploit \nworldwide products.",
                        ),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: InfoItem(
                          imagePath: AppAssets.frame4,
                          title: "CERTIFIED CARE",
                          description:
                          "Professionally grow \ncross-platform ideas.",
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class InfoItem extends StatelessWidget {
  final String imagePath;
  final String title;
  final String description;

  const InfoItem({
    super.key,
    required this.imagePath,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          imagePath,
          height: 150,
          width: 150,
          fit: BoxFit.cover,
        ),
        const SizedBox(height: 15),
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w700,
            letterSpacing: 1,
            fontFamily: 'Playfair'
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          description,
          style: const TextStyle(
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w400,
            color: Colors.white70,
            fontSize: 14,
            height: 1.4,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}



