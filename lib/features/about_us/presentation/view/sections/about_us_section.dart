import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../../core/constant/assets/assets.dart';
import '../../../../../core/constant/colors/app_colors.dart';
import '../widgets/about_hero_section/about_hero_buttons.dart';
import '../widgets/about_hero_section/about_hero_texts.dart';



class AboutHeroSection extends StatelessWidget {
  const AboutHeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height * 0.85;

    return SizedBox(
      height: h,
      width: double.infinity,
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              AppAssets.aboutUs,
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Color(0xCC000000),
                    Color(0x66000000),
                    Color(0x00000000),
                  ],
                  stops: [0.0, 0.35, 0.75],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 700),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AboutHeroTexts.title,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.white,
                          fontFamily: 'Roboto',
                          fontSize: 25,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        AboutHeroTexts.subtitle,
                        style: Theme.of(context).textTheme.displaySmall?.copyWith(
                          color: AppColors.orange,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Playfair',
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        AboutHeroTexts.subsubtitle,
                        style: Theme.of(context).textTheme.displaySmall?.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Playfair',
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        AboutHeroTexts.description,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Roboto',
                          fontSize: 20,
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 28),
                      const AboutHeroButtons(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


