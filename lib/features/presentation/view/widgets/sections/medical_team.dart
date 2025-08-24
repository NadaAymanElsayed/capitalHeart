import 'package:capital_heart/core/constant/assets/assets.dart';
import 'package:capital_heart/core/constant/colors/app_colors.dart';
import 'package:flutter/material.dart';

// class MedicalTeam extends StatelessWidget {
//   const MedicalTeam({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final doctorImages = [
//       AppAssets.medicalTeam1,
//       AppAssets.medicalTeam2,
//       AppAssets.medicalTeam3,
//       AppAssets.medicalTeam4,
//     ];
//
//     return Container(
//       color: Theme.of(context).scaffoldBackgroundColor,
//       padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 80),
//       child: Center(
//         child: ConstrainedBox(
//           constraints: const BoxConstraints(maxWidth: 1200),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 "OUR DOCTORS, OUR COMMUNITY",
//                 style: Theme.of(context).textTheme.labelLarge?.copyWith(
//                   color: Colors.grey[600],
//                   letterSpacing: 1.5,
//                 ),
//               ),
//               const SizedBox(height: 10),
//               Container(
//                 width: 60,
//                 height: 2,
//                 color: AppColors.orange,
//               ),
//               const SizedBox(height: 10),
//               RichText(
//                 text: TextSpan(
//                   style: Theme.of(context).textTheme.headlineMedium?.copyWith(
//                     fontWeight: FontWeight.bold,
//                     color: Theme.of(context).textTheme.bodyLarge?.color,
//                   ),
//                   children: const [
//                     TextSpan(text: "Meet Our "),
//                     TextSpan(
//                       text: "Distinguished",
//                       style: TextStyle(color: Colors.orange),
//                     ),
//                     TextSpan(text: " Medical Team"),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 16),
//
//               Text(
//                 "We believe that great doctors aren’t just experts in healthcare—they’re people who\n "
//                     "inspire, support, and lead by example in and out of the hospital.",
//                 style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                   color: Colors.grey[700],
//                   height: 1.5,
//                 ),
//               ),
//               const SizedBox(height: 40),
//
//               Wrap(
//                 spacing: 24,
//                 runSpacing: 28,
//                 children: [
//                   for (final img in doctorImages)
//                     _DoctorCard(
//                       imagePath: img,
//                       width: 230,
//                     ),
//                 ],
//               ),
//
//               const SizedBox(height: 16),
//               Align(
//                 alignment: Alignment.centerRight,
//                 child: TextButton(
//                   onPressed: () {},
//                   child: const Text(
//                     "Show More",
//                     style: TextStyle(
//                       color: AppColors.orange, // قريب من الأورنج بالصورة
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class _DoctorCard extends StatelessWidget {
//   final String imagePath;
//   final double width;
//
//   const _DoctorCard({
//     required this.imagePath,
//     this.width = 230,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(20.0),
//       child: SizedBox(
//         width: width,
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(12),
//           child: AspectRatio(
//             aspectRatio: 1, // مربع
//             child: Image.asset(
//               imagePath,
//               fit: BoxFit.cover,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

