import 'package:capital_heart/core/constant/colors/app_colors.dart';
import 'package:flutter/material.dart';


// class ContactSection extends StatelessWidget {
//   const ContactSection({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final bool isDark = Theme.of(context).brightness == Brightness.dark;
//     final Color textColor = isDark ? Colors.white : Colors.black;
//     const Color orangeColor = Colors.orange;
//
//     return Padding(
//       padding: const EdgeInsets.all(24.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "GREAT PRACTICE MEANS GREAT HEALTH CARE",
//             style: TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.w400,
//               color: Theme.of(context).brightness == Brightness.dark
//                   ? AppColors.white
//                   : AppColors.darkGray,
//             ),
//           ),
//           SizedBox(height: 15,),
//           Container(
//             width: 60,
//             height: 2,
//             color: AppColors.orange,
//           ),
//           const SizedBox(height: 25),
//           RichText(
//             text: TextSpan(
//               children: [
//                 TextSpan(
//                   text: "Capital Heart care ",
//                   style: TextStyle(
//                     fontSize: 28,
//                     fontWeight: FontWeight.bold,
//                     color: orangeColor,
//                   ),
//                 ),
//                 TextSpan(
//                   text: "in numbers",
//                   style: TextStyle(
//                     fontSize: 28,
//                     fontWeight: FontWeight.bold,
//                     color: textColor,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 25),
//           Text(
//             "Dynamically target high-payoff intellectual capital for customized technologies. "
//                 "Objectively integrate emerging core competencies.",
//             style: TextStyle(
//               fontSize: 14,
//               color: textColor.withOpacity(0.7),
//             ),
//           ),
//           const SizedBox(height: 32),
//
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: const [
//               Expanded(child: _StatCard(
//                 title: "10K+",
//                 subtitle: "VISITORS",
//                 description:
//                 "Visitors welcomed, reflecting our community’s trust in our care.",
//               )),
//               SizedBox(
//                 width: 15,
//               ),
//               Expanded(child: _StatCard(
//                 title: "95%",
//                 subtitle: "HEALING SUCCESS",
//                 description:
//                 "Progressively maintain extensive infomediaries via extensible niches.",
//               )),
//               SizedBox(
//                 width: 15,
//               ),
//               Expanded(child: _StatCard(
//                 title: "500+",
//                 subtitle: "PATIENTS SERVED",
//                 description:
//                 "Proactively fabricate one-to-one materials via effective e-business.",
//               )),
//               SizedBox(
//                 width: 15,
//               ),
//               Expanded(child: _StatCard(
//                 title: "15+",
//                 subtitle: "CERTIFICATES & AWARDS",
//                 description:
//                 "Objectively innovate empowered manufactured products whereas parallel platforms.",
//               )),
//               SizedBox(
//                 width: 15,
//               ),
//               Expanded(child: _StatCard(
//                 title: "20+",
//                 subtitle: "YEARS OF EXPERIENCE",
//                 description:
//                 "Dynamically reinvent market-driven opportunities and ubiquitous interfaces.",
//               )),
//             ],
//           )
//
//
//         ],
//       ),
//     );
//   }
// }
//
// class _StatCard extends StatelessWidget {
//   final String title;
//   final String subtitle;
//   final String description;
//
//   const _StatCard({
//     required this.title,
//     required this.subtitle,
//     required this.description,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final bool isDark = Theme.of(context).brightness == Brightness.dark;
//     final Color textColor = isDark ? Colors.white : Colors.black;
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           title,
//           style: TextStyle(
//             fontSize: 22,
//             fontWeight: FontWeight.bold,
//             color: textColor,
//           ),
//         ),
//         const SizedBox(height: 20),
//         Text(
//           subtitle,
//           style: TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.bold,
//             color: textColor.withOpacity(0.8),
//           ),
//         ),
//         const SizedBox(height: 20),
//         Container(
//           width: 60,
//           height: 2,
//           color: AppColors.orange,
//         ),
//         const SizedBox(height: 20),
//         Text(
//           description,
//           style: TextStyle(
//             fontSize: 12,
//             color: textColor.withOpacity(0.7),
//           ),
//         ),
//       ],
//     );
//   }
// }



