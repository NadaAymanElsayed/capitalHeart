import 'package:capital_heart/core/constant/assets/assets.dart';
import 'package:capital_heart/core/constant/colors/app_colors.dart';
import 'package:flutter/material.dart';




class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.black,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 90, vertical: 60),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildFooterRow(["Home"]),
                    buildFooterRow([
                      "About Us",
                      "General information",
                      "Team",
                      "Doctor’s profile",
                      "Galleries",
                      "Working hours",
                      "Appointments",
                      "Contact us",
                    ]),
                    buildFooterRow([
                      "Services",
                      "Heart surgery",
                      "Heart transplant",
                      "Valve diseases",
                      "Valve prolapse",
                      "Artery angioplasty",
                      "Pacemaker",
                    ]),
                    buildFooterRow([
                      "Overview",
                      "Departments",
                      "Procedures",
                      "Cost calculator",
                      "FAQ",
                      "Testimonials",
                      "Pricing",
                    ]),
                    buildFooterRow(["News"]),
                    buildFooterRow(["Portfolio", "Portfolio", "Projects"]),
                    buildFooterRow(["Contact Us"]),
                  ],
                ),
              ),

              const SizedBox(width: 40),

              Expanded(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      '+20 155 777 2331',
                      style: TextStyle(
                          color: AppColors.orange,
                          fontSize: 40,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Roboto'
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Divider(
                      color: Colors.grey,
                      thickness: 1,
                      height: 20,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          AppAssets.phoneW,
                          height: 41,
                          width: 41,
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "24/7 EMERGENCY Contact",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontFamily: 'Playfair',
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Call us now if you are in a medical emergency need, we will reply swiftly and provide you with a medical aid.',
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 40),

          const Divider(
            color: Colors.grey,
            thickness: 1,
            height: 20,
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Copyright by BoldThemes 2018. All rights reserved.",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
              Text(
                "LOCATION   CONTACT US   SERVICES   BACK TO PAGE TOP",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );

  }

  Widget buildFooterRow(List<String> items) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 1),
      child: Wrap(
        spacing: 10,
        runSpacing: 8,
        children: items
            .map((text) => Text(
          text,
          style: const TextStyle(color: Colors.white, fontSize: 14),
        ))
            .toList(),
      ),
    );
  }
}








