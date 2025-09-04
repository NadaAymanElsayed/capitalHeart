import 'package:flutter/material.dart';

import '../../../../../../core/constant/assets/assets.dart';


class ContactItem {
  final String imagePath;
  final String title;
  final String subtitle;

  const ContactItem({
    required this.imagePath,
    required this.title,
    required this.subtitle,
  });
}

final List<ContactItem> contactItems = [
  ContactItem(
    imagePath: AppAssets.contactSectionLocation,
    title: "ADDRESS",
    subtitle: "Medical City, R2 District\nNew Administrative Capital, Egypt",
  ),
  ContactItem(
    imagePath: AppAssets.contactSectionPhone,
    title: "CALL US",
    subtitle: "+20 155 777 2331\n+20 155 777 2331",
  ),
  ContactItem(
    imagePath: AppAssets.contactSectionMessage,
    title: "WRITE TO US",
    subtitle: "office@CapitalHeartCliniccare.com\nbook@CapitalHeartCliniccare.com",
  ),
  ContactItem(
    imagePath: AppAssets.contactSectionHeart,
    title: "BOOK AN APPOINTMENT",
    subtitle: "Click here to book an\nappointment at CapitalHeartCliniccare.",
  ),
];

class ContactItemWidget extends StatelessWidget {
  final ContactItem item;

  const ContactItemWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Image.asset(
            item.imagePath,
            width: 60,
            height: 60,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 10),
          Text(
            item.title,
            style: const TextStyle(
              fontFamily: 'Playfair',
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            item.subtitle,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
              fontFamily: 'Roboto',
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
