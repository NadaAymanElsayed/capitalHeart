import 'package:capital_heart/core/constant/assets/assets.dart';
import 'package:flutter/material.dart';


class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppAssets.bg),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        color: Colors.black.withOpacity(0.3),
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 60),
            const Text(
              "GREAT PRACTICE MEANS GREAT HEALTH CARE",
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
            const SizedBox(height: 10),
            RichText(
              text: const TextSpan(
                children: [
                  TextSpan(
                    text: "Heartcare",
                    style: TextStyle(
                      color: Colors.orange,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(
                    text: " in numbers",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Dynamically target high-payoff intellectual capital for customized technologies.\n"
                  "Objectively integrate emerging core competencies.",
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
            const SizedBox(height: 40),
            // Wrap لتوزيع الـ InfoCards بدون مشاكل layout
            LayoutBuilder(
              builder: (context, constraints) {
                return Center(
                  child: Wrap(
                    alignment: WrapAlignment.center, // توسيط العناصر أفقياً
                    spacing: 30, // المسافة بين الأعمدة
                    runSpacing: 30,
                    children: [
                      InfoCard(
                        icon: Icons.favorite,
                        width: 250, // تكبير الكارت
                        title: "HEALING SUCCESS",
                        subtitle:
                        "Progressively maintain extensive\ninfomediaries via extensible niches.",
                      ),
                      InfoCard(
                        icon: Icons.settings,
                        width: 250,
                        title: "OPERATIONAL SUCCESS",
                        subtitle:
                        "Efficiently enable enabled sources\nand cost effective products.",
                      ),
                      InfoCard(
                        icon: Icons.medical_information,
                        width: 250,
                        title: "DEDICATION FOR PATIENT",
                        subtitle:
                        "Progressively maintain extensive\ninfomediaries via extensible niches.",
                      ),
                      InfoCard(
                        icon: Icons.people,
                        width: 250,
                        title: "CARE EXPRESSED",
                        subtitle:
                        "Efficiently innovate open-source\ninfrastructures via inexpensive materials.",
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 60), // مسافة أسفل المحتوى
          ],
        ),
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final double width;

  const InfoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width, // استخدمي width اللي مرّرتيها
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 1.5),
            ),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16, // كمان ممكن تكبري حجم النص
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14, // كمان تكبري النص
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}



