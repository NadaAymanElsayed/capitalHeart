import 'package:capital_heart/features/about_us/presentation/view/sections/about_counters_section.dart';
import 'package:capital_heart/features/about_us/presentation/view/sections/about_team_section.dart';
import 'package:capital_heart/features/about_us/presentation/view/sections/about_us_section.dart';
import 'package:capital_heart/features/about_us/presentation/view/sections/contact_section.dart';
import 'package:capital_heart/features/about_us/presentation/view/sections/core_values_section.dart';
import 'package:capital_heart/features/about_us/presentation/view/sections/footer_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../home/presentation/cubit/navbar/navbar_cubit.dart';
import '../../../home/presentation/view/sections/navbar_section.dart';
import '../cubit/about_us/about_us_cubit.dart';
import '../cubit/about_us/about_us_state.dart';



class AboutUs extends StatelessWidget {
  const AboutUs({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AboutUsCubit, AboutUsState>(
      builder: (context, state) {
        // ممكن تتعاملي مع الـ state هنا لو حابة تظهر Loading أو Error
        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          body: Stack(
            children: [
              Positioned.fill(
                child: ListView(
                  padding: const EdgeInsets.only(top: 60),
                  children: const [
                    AboutHeroSection(),
                    CoreValuesSection(),
                    AboutCountersSection(),
                    AboutTeamSection(),
                    ContactAboutUs(),
                    FooterSectionAboutUs(),
                  ],
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: BlocProvider(
                  create: (_) => NavBarCubit(),
                  child: const TopNavBar(),
                ),
              ),
            ],
          ),
        );
      },
    );

  }
}


// class AboutUs extends StatelessWidget {
//   const AboutUs({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Theme.of(context).scaffoldBackgroundColor,
//       body: Stack(
//         children: [
//           Positioned.fill(
//             child: Padding(
//               padding: const EdgeInsets.only(top: 60),
//               child: ListView(
//                 children: const [
//                   AboutHeroSection(),
//                   CoreValuesSection(),
//                   AboutCountersSection(),
//                   AboutTeamSection(),
//                   ContactAboutUs(),
//                   FooterSectionAboutUs()
//                 ],
//               ),
//             ),
//           ),
//
//           Positioned(
//             top: 0,
//             left: 0,
//             right: 0,
//             child: BlocProvider(
//               create: (_) => NavBarCubit(),
//               child: TopNavBar(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }






