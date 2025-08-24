import 'package:capital_heart/core/constant/colors/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../../../core/constant/assets/assets.dart';


// class TestimonialsSection extends StatelessWidget {
//   const TestimonialsSection({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     const Color textColor = AppColors.white;
//     const Color accentColor = AppColors.orange;
//
//     return Container(
//       padding: const EdgeInsets.all(40),
//       decoration: BoxDecoration(
//         color: Theme.of(context).brightness == Brightness.dark
//             ? AppColors.gray
//             : AppColors.darkGray1,
//         image: const DecorationImage(
//           image: AssetImage(AppAssets.frame),
//           fit: BoxFit.cover,
//           opacity: 0.3,
//         ),
//       ),
//       child: Column(
//         children: [
//           Column(
//             children: [
//               Text(
//                 'A GOOD WORD MEANS A LOT',
//                 style: TextStyle(
//                   color: textColor,
//                   fontSize: 14,
//                 ),
//               ),
//               const SizedBox(height: 15),
//               Container(
//                 width: 60,
//                 height: 2,
//                 color: accentColor,
//               ),
//               const SizedBox(height: 16),
//             ],
//           ),
//           // عنوان Patient testimonials
//           RichText(
//             textAlign: TextAlign.center,
//             text: const TextSpan(
//               style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
//               children: [
//                 TextSpan(text: 'Patient ', style: TextStyle(color: AppColors.white)),
//                 TextSpan(text: 'testimonials', style: TextStyle(color: AppColors.orange)),
//               ],
//             ),
//           ),
//           const SizedBox(height: 8),
//           // جملة صغيرة أسفل العنوان
//           const Text(
//             'Hear what our patients say about us',
//             style: TextStyle(color: AppColors.white, fontSize: 14),
//             textAlign: TextAlign.center,
//           ),
//           const SizedBox(height: 40),
//           // الكروت
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _buildTestimonialCard(
//                 imagePath: AppAssets.doctest1,
//                 testimonial:
//                 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore.',
//                 name: 'LARAINE FLEMMING',
//                 role: 'CBR',
//                 textColor: textColor,
//                 accentColor: accentColor,
//               ),
//               _buildTestimonialCard(
//                 imagePath: AppAssets.doctest2,
//                 testimonial:
//                 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore.',
//                 name: 'HERBIE HAYNES',
//                 role: 'Valve Prolapse Repair',
//                 textColor: textColor,
//                 accentColor: accentColor,
//               ),
//               _buildTestimonialCard(
//                 imagePath: AppAssets.doctest3,
//                 testimonial:
//                 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore.',
//                 name: 'WILLIAM SMITH',
//                 role: 'TMR',
//                 textColor: textColor,
//                 accentColor: accentColor,
//               ),
//               _buildTestimonialCard(
//                 imagePath: AppAssets.doctest4,
//                 testimonial:
//                 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore.',
//                 name: 'ELLEN NORTON',
//                 role: 'Pacemaker implantation',
//                 textColor: textColor,
//                 accentColor: accentColor,
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildTestimonialCard({
//     required String imagePath,
//     required String testimonial,
//     required String name,
//     required String role,
//     required Color textColor,
//     required Color accentColor,
//   }) {
//     return Container(
//       width: 250,
//       child: Column(
//         children: [
//           Container(
//             height: 120,
//             alignment: Alignment.topCenter,
//             child: CircleAvatar(
//               radius: 60,
//               backgroundImage: AssetImage(imagePath),
//             ),
//           ),
//           const SizedBox(height: 16),
//           Text(
//             testimonial,
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               color: textColor,
//               fontSize: 14,
//               height: 1.5,
//             ),
//           ),
//           const SizedBox(height: 12),
//           // خط صغير تحت كل testimonial
//           Container(
//             width: 60,
//             height: 2,
//             color: accentColor,
//           ),
//           const SizedBox(height: 8),
//           Text(
//             name,
//             style: TextStyle(
//               color: textColor,
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             role,
//             style: TextStyle(
//               color: textColor,
//               fontSize: 12,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


// class TestimonialsSection extends StatelessWidget {
//   const TestimonialsSection({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Text("Testimonials",
//             style: Theme.of(context).textTheme.headlineMedium?.copyWith(
//               color: Colors.orange,
//               fontWeight: FontWeight.bold,
//             )),
//         const SizedBox(height: 20),
//         Wrap(
//           spacing: 20,
//           runSpacing: 20,
//           children: List.generate(
//             2,
//                 (index) => Container(
//               width: 400,
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 color: Colors.grey[850],
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: const Text(
//                 "Client feedback goes here...",
//                 style: TextStyle(color: Colors.white),
//               ),
//             ),
//           ),
//         )
//       ],
//     );
//   }
// }