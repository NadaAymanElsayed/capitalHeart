import 'package:flutter/material.dart';
import '../../../../../core/constant/assets/assets.dart';
import '../../../../../core/constant/colors/app_colors.dart';
import '../widgets/contact_about_us/contact_items.dart';


class ContactAboutUs extends StatelessWidget {
  const ContactAboutUs({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppAssets.contactSectionBG),
          fit: BoxFit.cover,
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(height: 40),
          RichText(
            text: const TextSpan(
              style: TextStyle(fontSize: 28, color: Colors.white),
              children: [
                TextSpan(
                  text: "Get in ",
                  style: TextStyle(
                    fontFamily: 'Playfair',
                    fontSize: 60,
                    color: AppColors.white,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                TextSpan(
                  text: "touch",
                  style: TextStyle(
                    color: Colors.orange,
                    fontWeight: FontWeight.w800,
                    fontFamily: 'Playfair',
                    fontSize: 60,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Come and visit our quarters or simply send us an email anytime you want.\n"
                "We are open to all suggestions from our audience.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 20,
              fontFamily: 'Roboto',
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 30),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              AppAssets.contactSectionMap,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: contactItems
                .map((item) => ContactItemWidget(item: item))
                .toList(),
          ),
        ],
      ),
    );
  }
}

