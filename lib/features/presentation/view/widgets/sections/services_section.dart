import 'package:capital_heart/core/constant/colors/app_colors.dart';
import 'package:flutter/material.dart';
import '../../../../../core/constant/assets/assets.dart';


// class ServiceSection extends StatelessWidget {
//   const ServiceSection({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 30, right: 25, bottom: 25, top: 70),
//       child: SizedBox(
//         height: 600,
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Expanded(
//               flex: 4,
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Flexible(
//                     child: ServiceCard(
//                       image: AppAssets.service1,
//                       subtitle: "A BETTER LIFE",
//                       title: "Heart surgery",
//                       description:
//                       "Uniquely deploy cross-unit benefits with wireless testing procedures. "
//                           "Collaboratively build backward-compatible relationships whereas tactical paradigms.",
//                     ),
//                   ),
//                   Flexible(
//                     child: ServiceCard(
//                       image: AppAssets.service2,
//                       subtitle: "GETTING A NEW CHANCE",
//                       title: "Valve prolapse",
//                       description:
//                       "Quickly incentivize impactful action items before tactical collaboration and idea-sharing. "
//                           "Monotonically engage intellectual capital through wireless opportunities.",
//                     ),
//                   ),
//                   Flexible(
//                     child: ServiceCard(
//                       image: AppAssets.service3,
//                       subtitle: "SAVING LIVES",
//                       title: "Emergencies",
//                       description:
//                       "Globally harness multimedia based collaboration and idea-sharing with backend products. "
//                           "Continually whiteboard superior opportunities via covalent scenarios.",
//                     ),
//                   ),
//                   Flexible(
//                     child: ServiceCard(
//                       image: AppAssets.service4,
//                       subtitle: "ONLINE CARE",
//                       title: "Virtual",
//                       description:
//                       "Get expert medical advice, video consultations, and digital prescriptions – all from the comfort "
//                           "of your home, anytime you need it.",
//                       isLastCard: true,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Expanded(
//               flex: 1,
//               child: Padding(
//                 padding: const EdgeInsets.only(top: 10.0),
//                 child: Container(
//                   height: 750,
//                   color: Colors.black87,
//                   padding: const EdgeInsets.all(16),
//                   child: InfoItemWidget(
//                     imagePath: AppAssets.service5, // الصورة الكبيرة فوق
//                     rows: [
//                       InfoRowData(
//                         leadingImagePath: AppAssets.phone,
//                         subtitle: "24/7 EMERGENCY",
//                         title: "+20 155 777 2331",
//                       ),
//                       InfoRowData(
//                         leadingImagePath: AppAssets.location,
//                         subtitle: "OUR LOCATION",
//                         title: "Medical City, R2 District \n New Administrative Capital, Egypt",
//                       ),
//                       InfoRowData(
//                         leadingImagePath: AppAssets.heartS,
//                         subtitle: "DEDICATED DOCTOR",
//                         title: "Contact us to get a dedicated \n doctor for your issues.",
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class ServiceCard extends StatelessWidget {
//   final String image;
//   final String subtitle;
//   final String title;
//   final String description;
//   final bool isLastCard;
//
//   const ServiceCard({
//     super.key,
//     required this.image,
//     required this.subtitle,
//     required this.title,
//     required this.description,
//     this.isLastCard = false,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const SizedBox(height: 10),
//         Image.asset(
//           image,
//           fit: BoxFit.cover,
//           height: 200,
//           width: double.infinity,
//         ),
//         Expanded(
//           child: Container(
//             color: AppColors.orange,
//             padding: const EdgeInsets.all(16),
//             child: SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const SizedBox(height: 20),
//                   Text(
//                     subtitle.toUpperCase(),
//                     style: const TextStyle(
//                       color: Colors.white70,
//                       fontSize: 17,
//                       fontFamily: 'Roboto',
//                       fontWeight: FontWeight.w100,
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   Container(
//                     width: 60,
//                     height: 3,
//                     color: Colors.black,
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     title,
//                     style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 15,
//                         fontWeight: FontWeight.bold,
//                         fontFamily: 'Playfair'),
//                   ),
//                   const SizedBox(height: 10),
//                   Text(
//                     description,
//                     style: const TextStyle(
//                         color: Colors.white70, fontSize: 13, fontFamily: 'Roboto'),
//                   ),
//                   SizedBox(height: isLastCard ? 110 : 90),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.white,
//                           foregroundColor: Colors.black,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(30),
//                           ),
//                         ),
//                         onPressed: () {},
//                         child: const Text(
//                           "FIND OUT MORE",
//                           style: TextStyle(
//                             fontFamily: 'Roboto',
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ],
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
//
// class InfoItemWidget extends StatelessWidget {
//   final String? imagePath;
//   final List<InfoRowData> rows;
//   final double leadingSize;
//   final double rowSpacing;
//
//   const InfoItemWidget({
//     super.key,
//     this.imagePath,
//     required this.rows,
//     this.leadingSize = 40,
//     this.rowSpacing = 16,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         if (imagePath != null)
//           SizedBox(
//             height: 250,
//             width: double.infinity,
//             child: ClipRRect(
//               child: Image.asset(
//                 imagePath!,
//                 fit: BoxFit.cover,
//               ),
//             ),
//           ),
//         const SizedBox(height: 25),
//         ...rows.map((row) {
//           return Padding(
//             padding: EdgeInsets.only(bottom: rowSpacing ),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 if (row.leadingImagePath != null)
//                   Image.asset(
//                     row.leadingImagePath!,
//                     width: leadingSize,
//                     height: leadingSize,
//                     fit: BoxFit.cover,
//                   )
//                 else
//                   SizedBox(width: leadingSize, height: leadingSize),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.stretch,
//                     children: [
//                       Text(
//                         row.subtitle,
//                         style: const TextStyle(
//                           color: Colors.white70,
//                           fontSize: 12,
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         row.title,
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 14,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           );
//         }).toList(),
//       ],
//     );
//   }
// }
//
// class InfoRowData {
//   final String? leadingImagePath;
//   final String subtitle;
//   final String title;
//
//   InfoRowData({
//     this.leadingImagePath,
//     required this.subtitle,
//     required this.title,
//   });
// }
















