import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constant/assets/assets.dart';
import '../../../../../core/constant/colors/app_colors.dart';
import '../../../domian/entities/testimonial.dart';
import '../../cubit/testimonial/testimonial_cubit.dart';
import '../../cubit/testimonial/testimonial_state.dart';
import '../../widgets/testimonials.dart';

class TestimonialsSection extends StatelessWidget {
  const TestimonialsSection({super.key});

  @override
  Widget build(BuildContext context) {
    const Color textColor = AppColors.white;
    const Color accentColor = AppColors.orange;

    return BlocBuilder<TestimonialCubit, TestimonialState>(
      builder: (context, state) {
        List<Testimonial> testimonials = [];
        if (state is TestimonialLoaded) {
          testimonials = state.testimonials;
        }

        return Container(
          height: 800,
          padding: const EdgeInsets.all(40),
          decoration: BoxDecoration(
            color: Theme.of(context).brightness == Brightness.dark
                ? AppColors.gray
                : AppColors.darkGray1,
            image: const DecorationImage(
              image: AssetImage(AppAssets.frame),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 125, right: 121),
            child: Column(
              children: [
                Column(
                  children: [
                    SizedBox(height: 100,),
                    Text(
                      'A GOOD WORD MEANS A LOT',
                      style: TextStyle(
                        fontFamily: 'Roboto',
                        color: textColor,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Container(
                      width: 60,
                      height: 2,
                      color: accentColor,
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
                RichText(
                  textAlign: TextAlign.center,
                  text: const TextSpan(
                    style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold,
                    ),
                    children: [
                      TextSpan(
                          text: 'Patient ',
                          style: TextStyle(color: AppColors.white,
                              fontFamily: 'Playfair',
                              fontWeight: FontWeight.w700,
                          fontSize: 70)),
                      TextSpan(
                          text: 'testimonials',
                          style: TextStyle(color: AppColors.orange,
                              fontFamily: 'Playfair',
                              fontWeight: FontWeight.w700,
                              fontSize: 70)),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Hear what our patients say about us',
                  style: TextStyle(color: AppColors.white, fontSize: 14),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: testimonials
                      .map((t) => buildTestimonialCard(
                    testimonial: t,
                    textColor: textColor,
                    accentColor: accentColor,
                  ))
                      .toList(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }}