import 'package:flutter/material.dart';
import '../../../../../core/constant/assets/assets.dart';
import '../../../../../core/constant/colors/app_colors.dart';
import '../../../data/doctor_repository_impl.dart';
import '../../cubit/doctors/doctors_cubit.dart';
import '../../cubit/doctors/doctors_state.dart';
import '../../widgets/DoctorCard.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class DoctorsSection extends StatelessWidget {
  const DoctorsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DoctorCubit(DoctorRepositoryImpl())..fetchDoctors(),
      child: BlocBuilder<DoctorCubit, DoctorState>(
        builder: (context, state) {
          if (state is DoctorLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is DoctorLoaded) {
            return SingleChildScrollView(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Column(
                    children: [
                      LayoutBuilder(
                        builder: (context, constraints) {
                          if (constraints.maxWidth < 800) {
                            return Column(
                              children: [
                                Image.asset(AppAssets.docwalid, height: 300, fit: BoxFit.contain),
                                const SizedBox(height: 20),
                                buildTexts(context),
                              ],
                            );
                          } else {
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Image.asset(AppAssets.docwalid, height: 500, fit: BoxFit.contain),
                                ),
                                const SizedBox(width: 30),
                                Expanded(flex: 2, child: Padding(padding: const EdgeInsets.only(top: 20), child: buildTexts(context))),
                              ],
                            );
                          }
                        },
                      ),
                      const SizedBox(height: 200),
                    ],
                  ),

                  Positioned(
                    bottom: -270,
                    left: 180,
                    right: 0,
                    child: SizedBox(
                      height: 500,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            for (var i = 0; i < state.doctors.length; i++) ...[
                              DoctorCard(
                                doctor: state.doctors[i],
                                adjusted: i % 2 == 0,
                              ),
                              const SizedBox(width: 15),
                            ]
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          } else {
            return const Text("Error loading doctors");
          }
        },
      ),
    );
  }

  Widget buildTexts(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;
    final secondaryTextColor = isDark ? Colors.white70 : Colors.black54;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("INTRODUCING OUR TEAM", style: TextStyle(color: secondaryTextColor, fontSize: 14)),
        const SizedBox(height: 10),
        Container(width: 60, height: 2, color: AppColors.orange),
        const SizedBox(height: 10),
        RichText(
          text: TextSpan(
            children: [
              const TextSpan(
                text: "Great Passion \n",
                style: TextStyle(
                  fontFamily: 'Playfair',
                  fontWeight: FontWeight.w700,
                  color: Colors.orange,
                  fontSize: 33,
                ),
              ),
              TextSpan(text: "for healing", style: TextStyle(color: textColor, fontSize: 28)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          "Some up and coming trends are healthcare consolidation for independent healthcare \ncenters that see a cut in unforeseen payouts. High deductible health plans are also \nexpected to transpire along with a growth of independent practices.",
          style: TextStyle(
              color: isDark ? Colors.white : AppColors.darkGray,
              fontSize: 14,
          fontFamily: 'Roboto'),
        ),
        SizedBox(height: 20,),
        Align(
          alignment: Alignment.bottomCenter,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text('Walid Eltahlawy',
              style: TextStyle(
                fontFamily: 'Roboto',
                fontWeight: FontWeight.w800,
                color: AppColors.orange
              ),),
          Text(
                'Cardiac transplant specialist',
                style: TextStyle(
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
          Image.asset(
                isDark ? AppAssets.signaturedark : AppAssets.signaturelight,
                width: 150,
                height: 50,
              )
            ],

          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Image.asset(AppAssets.team, height: 100),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'PROFESSIONAL TEAM \n Globally harness multimedia based \n collaboration and idea-sharing with \n backend products. Continually \n whiteboard superior opportunities.',
                style: TextStyle(
                  fontSize: 10,
                  fontFamily: "RobotoItalic",
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
            ),
            const SizedBox(width: 50),
            Image.asset(AppAssets.heart, height: 100),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'SERVICES AND TECHNOLOGY \n Leverage agile frameworks to provide a\n robust synopsis for high level overviews.\n Iterative approaches to corporate\n strategy foster collaborative thinking.',
                style: TextStyle(
                  fontSize: 10,
                  fontFamily: "RobotoItalic",
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
            ),
          ],
        )
      ],
    );
  }
}


