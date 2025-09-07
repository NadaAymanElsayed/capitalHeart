import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
      padding: const EdgeInsets.only(left: 130, right: 122),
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
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.w400,
                  fontSize: 20,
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
                    fontFamily: 'Playfair',
                  ),
                  children: const [
                    TextSpan(
                        text: "Meet Our ",
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 60,
                        )),
                    TextSpan(
                        text: "Distinguished",
                        style: TextStyle(
                            color: AppColors.orange,
                            fontWeight: FontWeight.w800,
                            fontSize: 60)),
                    TextSpan(
                        text: " Medical Team",
                        style: TextStyle(
                            fontWeight: FontWeight.w400, fontSize: 60)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "We believe that great doctors aren’t just experts in healthcare—they’re people who\n"
                    "inspire, support, and lead by example in and out of the hospital.",
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Color.fromRGBO(255, 255, 255, 1),
                  height: 1.5,
                  fontFamily: 'Roboto',
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 40),

              BlocBuilder<MedicalTeamCubit, MedicalTeamState>(
                builder: (context, state) {
                  List<MedicalDoctor> doctors;
                  bool showAll = false;

                  if (state is MedicalTeamUpdated) {
                    doctors = state.doctors;
                    showAll = state.showAll;
                  } else {
                    final cubit = context.read<MedicalTeamCubit>();
                    doctors = cubit.displayedDoctors;
                    showAll = cubit.showAll;
                  }

                  return Column(
                    children: [
                      Wrap(
                        spacing: 5,
                        runSpacing: 28,
                        children: doctors
                            .map((doctor) =>
                            MedicalTeam(imagePath: doctor.imagePath))
                            .toList(),
                      ),
                      const SizedBox(height: 16),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            context.read<MedicalTeamCubit>().toggleShow();
                          },
                          child: Text(
                            showAll ? "Show Less" : "Show More",
                            style: const TextStyle(
                              color: AppColors.orange,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}


