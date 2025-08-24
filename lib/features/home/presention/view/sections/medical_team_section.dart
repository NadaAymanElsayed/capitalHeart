import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/constant/assets/assets.dart';
import '../../../../../core/constant/colors/app_colors.dart';
import '../../../domian/entities/MedicalDoctor.dart';
import '../../cubit/medical_team/medical_team_cubit.dart';
import '../../widgets/medical_team.dart';

class MedicalTeamSection extends StatelessWidget {
  const MedicalTeamSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 80),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "OUR DOCTORS, OUR COMMUNITY",
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Colors.grey[600],
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 10),
              Container(width: 60, height: 2, color: AppColors.orange),
              const SizedBox(height: 10),
              RichText(
                text: TextSpan(
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).textTheme.bodyLarge?.color,
                  ),
                  children: const [
                    TextSpan(text: "Meet Our "),
                    TextSpan(
                      text: "Distinguished",
                      style: TextStyle(color: Colors.orange),
                    ),
                    TextSpan(text: " Medical Team"),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "We believe that great doctors aren’t just experts in healthcare—they’re people who "
                    "inspire, support, and lead by example in and out of the hospital.",
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.grey[700],
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 40),

              BlocBuilder<MedicalTeamCubit, List<MedicalDoctor>>(
                builder: (context, doctors) {
                  return Wrap(
                    spacing: 24,
                    runSpacing: 28,
                    children: doctors
                        .map((doctor) => MedicalTeam(imagePath: doctor.imagePath))
                        .toList(),
                  );
                },
              ),

              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: const Text(
                    "Show More",
                    style: TextStyle(
                      color: AppColors.orange,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

