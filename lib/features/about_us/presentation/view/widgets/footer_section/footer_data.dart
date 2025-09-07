import 'package:flutter/material.dart';
import '../../../../../../core/constant/assets/assets.dart';
import '../../../../../../core/constant/colors/app_colors.dart';

class FooterLinksAndContact extends StatelessWidget {
  const FooterLinksAndContact({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 130, right: 120),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // الجزء الأول: روابط الفوتر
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
          Expanded(
            flex: 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  '+20 155 777 2331',
                  style: TextStyle(
                      color: AppColors.orange,
                      fontSize: 40,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Roboto'),
                ),
                const SizedBox(height: 8),
                const Divider(color: Colors.grey, thickness: 1, height: 20),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(AppAssets.phoneW, height: 41, width: 41),
                    const SizedBox(width: 20),
                    const Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                           Text(
                              '24/7 EMERGENCY Contact',
                              style: TextStyle(color: AppColors.white, fontSize: 13,
                              fontFamily: 'Playfair',
                              fontWeight: FontWeight.w700),
                            ),

                          SizedBox(height: 5,),
                          Text('Call us now if you are in a medical emergency need, we will reply swiftly and provide you with a medical aid.',
                          style: TextStyle(
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.w400,
                            fontSize: 13
                          ),)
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
