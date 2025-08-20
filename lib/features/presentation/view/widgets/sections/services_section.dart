import 'package:capital_heart/core/constant/colors/app_colors.dart';
import 'package:flutter/material.dart';
import '../../../../../core/constant/assets/assets.dart';


class ServiceSection extends StatelessWidget {
  const ServiceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 30 , right: 25 , bottom: 25 , top: 70),
      child: SizedBox(
        height: 600,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 4,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Flexible(
                    child: ServiceCard(
                      image: AppAssets.service1,
                      subtitle: "A BETTER LIFE",
                      title: "Heart surgery",
                      description:
                      "Uniquely deploy cross-unit benefits with wireless testing procedures. "
                          "Collaboratively build backward-compatible relationships whereas tactical paradigms.",
                    ),
                  ),
                  Flexible(
                    child: ServiceCard(
                      image: AppAssets.service2,
                      subtitle: "GETTING A NEW CHANCE",
                      title: "Valve prolapse",
                      description:
                      "Quickly incentivize impactful action items before tactical collaboration and idea-sharing. "
                          "Monotonically engage intellectual capital through wireless opportunities.",
                    ),
                  ),
                  Flexible(
                    child: ServiceCard(
                      image: AppAssets.service3,
                      subtitle: "SAVING LIVES",
                      title: "Emergencies",
                      description:
                      "Globally harness multimedia based collaboration and idea-sharing with backend products. "
                          "Continually whiteboard superior opportunities via covalent scenarios.",
                    ),
                  ),
                  Flexible(
                    child: ServiceCard(
                      image: AppAssets.service4,
                      subtitle: "ONLINE CARE",
                      title: "Virtual",
                      description:
                      "Get expert medical advice, video consultations, and digital prescriptions – all from the comfort "
                          "of your home, anytime you need it.",
                    ),
                  ),
                ],
              ),
            ),

            // الصندوق الأسود
            Expanded(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  height: 500,
                  color: Colors.black87,
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      InfoItem(
                        imagePath: AppAssets.service5,
                        icon: Icons.location_on,
                        title: "OUR LOCATION",
                        subtitle: "Medical City, R2 District\nNew Administrative Capital, Egypt",
                      ),

                      InfoItem(
                        icon: Icons.location_on,
                        title: "OUR LOCATION",
                        subtitle:
                        "Medical City, R2 District\nNew Administrative Capital, Egypt",
                      ),

                      InfoItem(
                        icon: Icons.person,
                        title: "DEDICATED DOCTOR",
                        subtitle:
                        "Contact us to get a dedicated doctor for your issues.",
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final String image;
  final String subtitle;
  final String title;
  final String description;

  const ServiceCard({
    super.key,
    required this.image,
    required this.subtitle,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        Image.asset(
          image,
          fit: BoxFit.cover,
          height: 200,
          width: double.infinity,
        ),
        Flexible(
          child: Container(
            height: 300,
            color: AppColors.orange,
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    subtitle.toUpperCase(),
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    description,
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text("FIND OUT MORE"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}


class InfoItem extends StatelessWidget {
  final IconData? icon;       // الأيقونة الصغيرة
  final String? imagePath;    // الصورة الكبيرة فوق
  final String title;
  final String subtitle;

  const InfoItem({
    super.key,
    this.icon,
    this.imagePath,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (imagePath != null)
            Image.asset(
              imagePath!,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (icon != null)
                Icon(icon, color: Colors.orange, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}














