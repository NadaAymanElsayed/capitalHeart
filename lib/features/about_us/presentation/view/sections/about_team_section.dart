import 'package:capital_heart/features/about_us/presentation/view/widgets/about_team_section/doctors_data.dart';
import 'package:flutter/material.dart';
import '../widgets/about_team_section/doctor_card.dart';


class AboutTeamSection extends StatelessWidget {
  const AboutTeamSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF1C1C1C),
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "PEOPLE YOU CAN TRUST",
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Colors.grey[400],
              letterSpacing: 2,
              fontFamily: 'Roboto',
            ),
          ),
          const SizedBox(height: 12),
          RichText(
            text: TextSpan(
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              children: const [
                TextSpan(
                  text: "Your reliable team\n",
                  style: TextStyle(
                    fontFamily: 'Playfair',
                    fontWeight: FontWeight.w400,
                    fontSize: 40,
                  ),
                ),
                TextSpan(
                  text: "Capital Heart ",
                  style: TextStyle(
                    color: Colors.orange,
                    fontFamily: 'Playfair',
                    fontWeight: FontWeight.w800,
                    fontSize: 40,
                  ),
                ),
                TextSpan(
                  text: "caredoctors",
                  style: TextStyle(
                    color: Colors.orange,
                    fontFamily: 'Playfair',
                    fontWeight: FontWeight.w800,
                    fontSize: 60,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            "Objectively integrate enterprise-wide strategic theme areas with functionalized\ninfrastructures. Interactively productize premium technologies.",
            style: TextStyle(
              color: Colors.grey[400],
              fontSize: 20,
              fontFamily: 'Roboto',
            ),
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: DoctorsData.doctors
                .map((doctor) => DoctorCard(
              imagePath: doctor["image"]!,
              smallImagePath: doctor["smallImage"]!,
              role: doctor["role"]!,
              name: doctor["name"]!,
              description: doctor["description"]!,
            ))
                .toList(),
          ),
        ],
      ),
    );
  }
}




