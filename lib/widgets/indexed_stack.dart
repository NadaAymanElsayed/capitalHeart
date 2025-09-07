import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../features/about_us/presentation/view/about_us.dart';
import '../features/home/presentation/cubit/navbar/navbar_cubit.dart';
import '../features/home/presentation/view/home.dart';
import '../features/home/presentation/view/sections/navbar_section.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final navState = context.watch<NavBarCubit>().state;

    return Scaffold(
      body: Stack(
        children: [
          IndexedStack(
            index: navState.selectedIndex,
            children: const [
              HomeScreen(),
              AboutUs(),
              // ServicesPage(),
              // OverviewPage(),
              // NewsPage(),
              // PortfolioPage(),
              // ContactPage(),
            ],
          ),

          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: TopNavBar(),
          ),
        ],
      ),
    );
  }
}

// MainScreen.dart
// class MainScreen extends StatelessWidget {
//   const MainScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final navState = context.watch<NavBarCubit>().state;
//
//     return Scaffold(
//       body: Column(
//         children: [
//           // NavBar ثابت
//
//           Expanded(
//             child: IndexedStack(
//               index: navState.selectedIndex,
//               children: const [
//                 HomeScreen(),
//                 AboutUs(),
//                 // ServicesPage(),
//                 // OverviewPage(),
//                 // NewsPage(),
//                 // PortfolioPage(),
//                 // ContactPage(),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }