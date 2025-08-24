import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constant/assets/assets.dart';
import '../../../../core/constant/colors/app_colors.dart';
import '../cubit/service/service_cubit.dart';
import '../view/sections/service.dart';

class ServiceCard extends StatelessWidget {
  final String image;
  final String subtitle;
  final String title;
  final String description;
  final bool isLastCard;

  const ServiceCard({
    super.key,
    required this.image,
    required this.subtitle,
    required this.title,
    required this.description,
    this.isLastCard = false,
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
        Expanded(
          child: Container(
            color: AppColors.orange,
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  Text(
                    subtitle.toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 17,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w100,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Container(
                    width: 60,
                    height: 3,
                    color: Colors.black,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Playfair'),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    description,
                    style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                        fontFamily: 'Roboto'),
                  ),
                  SizedBox(height: isLastCard ? 110 : 90),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {},
                        child: const Text(
                          "FIND OUT MORE",
                          style: TextStyle(
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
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



// class ServiceCard extends StatelessWidget {
//   final Service service;
//   final bool isLastCard;
//
//   const ServiceCard({
//     super.key,
//     required this.service,
//     this.isLastCard = false,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const SizedBox(height: 10),
//         service.image.isNotEmpty
//             ? Image.asset(
//           service.image,
//           fit: BoxFit.cover,
//           height: 200,
//           width: double.infinity,
//         )
//             : Container(
//           height: 200,
//           width: double.infinity,
//           color: Colors.grey,
//           child: const Center(child: Icon(Icons.image, size: 50)),
//         ),
//         Flexible(
//           child: Container(
//             color: AppColors.orange,
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const SizedBox(height: 20),
//                 Text(
//                   service.subtitle.isNotEmpty ? service.subtitle.toUpperCase() : 'NO SUBTITLE',
//                   style: const TextStyle(
//                     color: Colors.white70,
//                     fontSize: 17,
//                     fontFamily: 'Roboto',
//                     fontWeight: FontWeight.w100,
//                   ),
//                 ),
//                 const SizedBox(height: 15),
//                 Container(width: 60, height: 3, color: Colors.black),
//                 const SizedBox(height: 8),
//                 Text(
//                   service.title.isNotEmpty ? service.title : 'NO TITLE',
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 15,
//                     fontWeight: FontWeight.bold,
//                     fontFamily: 'Playfair',
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 Text(
//                   service.description.isNotEmpty ? service.description : 'NO DESCRIPTION',
//                   style: const TextStyle(
//                     color: Colors.white70,
//                     fontSize: 13,
//                     fontFamily: 'Roboto',
//                   ),
//                 ),
//                 SizedBox(height: isLastCard ? 110 : 90),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.white,
//                         foregroundColor: Colors.black,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(30),
//                         ),
//                       ),
//                       onPressed: () {},
//                       child: const Text(
//                         "FIND OUT MORE",
//                         style: TextStyle(
//                           fontFamily: 'Roboto',
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }







// class ServiceCard extends StatelessWidget {
//   final Service service;
//   final bool isLastCard;
//
//   const ServiceCard({
//     super.key,
//     required this.service,
//     this.isLastCard = false,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const SizedBox(height: 10),
//         Image.asset(service.image, height: 200, fit: BoxFit.cover),
//         Flexible(
//           child: Container(
//             color: AppColors.orange,
//             padding: const EdgeInsets.all(16),
//             child: SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(service.subtitle.toUpperCase(),
//                       style: const TextStyle(color: Colors.white70)),
//                   const SizedBox(height: 8),
//                   Text(service.title,
//                       style: const TextStyle(
//                           color: Colors.white, fontWeight: FontWeight.bold)),
//                   const SizedBox(height: 8),
//                   Text(service.description,
//                       style: const TextStyle(color: Colors.white70)),
//                   SizedBox(height: isLastCard ? 110 : 90),
//                   Center(
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.white,
//                         foregroundColor: Colors.black,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(30)),
//                       ),
//                       onPressed: () {},
//                       child: const Text(
//                         "FIND OUT MORE",
//                         style: TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }






