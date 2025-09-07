import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/constant/colors/app_colors.dart';
import '../../cubit/help/help_cubit.dart';
import '../../widgets/help.dart';

class HelpSection extends StatelessWidget {
  const HelpSection({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color primaryTextColor = isDark ? AppColors.white : Colors.black;
    final Color secondaryTextColor = isDark ? Colors.white70 : Colors.black54;
    final Color containerBackground = isDark ? AppColors.black : AppColors.white;

    return BlocProvider(
      create: (_) => HelpCubit(),
      child: Padding(
        padding: const EdgeInsets.only(left: 125, right: 122, top: 100, bottom: 50),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left Section
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'SERVICES AT ONE GLANCE',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 25,
                          letterSpacing: 1.2,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Roboto',
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(width: 60, height: 2, color: AppColors.orange),
                      RichText(
                        text: TextSpan(
                          style: const TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                          children: [
                            TextSpan(
                              text: 'How can we\n',
                              style: TextStyle(
                                color: primaryTextColor,
                                fontFamily: 'Playfair',
                                fontWeight: FontWeight.w400,
                                fontSize: 50,
                              ),
                            ),
                            const TextSpan(
                              text: 'Help you?',
                              style: TextStyle(
                                color: AppColors.orange,
                                fontFamily: 'Playfair',
                                fontWeight: FontWeight.w800,
                                fontSize: 50,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: 500,
                        child: Text(
                          'Credibly innovate granular internal or “organic“ sources whereas high standards in web-readiness. Energistically scale future-proof core competencies vis-a-vis impactful experiences. Dramatically synthesize integrated schemas with optimal networks.',
                          style: TextStyle(
                            color: primaryTextColor,
                            fontSize: 19,
                            fontWeight: FontWeight.w400,
                            height: 1.6,
                            fontFamily: 'Roboto',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 40),

                // Booking Form على اليمين
                Container(
                  width: 370,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    border: Border.all(color: primaryTextColor, width: 4),
                    borderRadius: BorderRadius.circular(1),
                    color: containerBackground,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "BOOK WITHIN MINUTES",
                        style: TextStyle(
                          color: secondaryTextColor,
                          fontFamily: 'Roboto',
                          fontSize: 16,
                          letterSpacing: 1.2,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(width: 60, height: 2, color: AppColors.orange),
                      const SizedBox(height: 8),
                      const Text(
                        'Consult our doctors',
                        style: TextStyle(
                          letterSpacing: 1,
                          fontFamily: 'Playfair',
                          color: AppColors.orange,
                          fontSize: 25,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "Select the doctor you prefer to get a checkup and book a visit with them in a matter of minutes. Simply select from the list below.",
                        style: TextStyle(
                          color: secondaryTextColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Roboto',
                        ),
                      ),
                      const SizedBox(height: 20),
                      DropdownButtonFormField<String>(
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: const Color(0x12F0EAE1),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide(color: primaryTextColor),
                          ),
                        ),
                        dropdownColor: containerBackground,
                        style: TextStyle(color: primaryTextColor),
                        hint: Text(
                          "CHOOSE A DOCTOR",
                          style: TextStyle(color: primaryTextColor,
                          fontFamily: 'Roboto',
                          fontWeight: FontWeight.w700,
                          fontSize: 10),
                        ),
                        items: const [
                          DropdownMenuItem(value: "doc1", child: Text("Dr. Walid Eltahlawy")),
                          DropdownMenuItem(value: "doc2", child: Text("Dr. Anna Wilson")),
                          DropdownMenuItem(value: "doc3", child: Text("Dr. Peggie Cannon")),
                          DropdownMenuItem(value: "doc4", child: Text("Dr. Hubert Jackson")),
                        ],
                        onChanged: (value) {},
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 60),

            // Help Cards في المنتصف
            BlocBuilder<HelpCubit, HelpState>(
              builder: (context, state) {
                if (state is HelpLoaded) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: state.services.map((service) {
                      return HelpCard(
                        image: service.image,
                        title: service.title,
                        description: service.description,
                      );
                    }).toList(),
                  );
                }
                return const SizedBox();
              },
            ),

            const SizedBox(height: 20),

            // Show More Services على اليمين
            Align(
              alignment: Alignment.centerRight,
              child: InkWell(
                onTap: () {},
                child: const Text(
                  'Show More Services',
                  style: TextStyle(color: AppColors.orange),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}



