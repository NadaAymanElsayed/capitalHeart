import 'package:capital_heart/core/constant/assets/assets.dart';
import 'package:capital_heart/core/constant/colors/app_colors.dart';
import 'package:flutter/material.dart';

//
// class IconInfo extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String subtitle;
//   final Color textColor;
//   final Color secondaryTextColor;
//
//   const IconInfo({
//     super.key,
//     required this.icon,
//     required this.title,
//     required this.subtitle,
//     required this.textColor,
//     required this.secondaryTextColor,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Icon(icon, color: AppColors.orange, size: 30),
//         const SizedBox(width: 8),
//         Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               title,
//               style: TextStyle(
//                   color: textColor, fontWeight: FontWeight.bold, fontSize: 14),
//             ),
//             Text(
//               subtitle,
//               style: TextStyle(color: secondaryTextColor, fontSize: 12),
//             ),
//           ],
//         )
//       ],
//     );
//   }
// }
//
// class DoctorCard extends StatelessWidget {
//   final String image;
//   final String smallImage;
//   final String title;
//   final String name;
//   final String description;
//
//   const DoctorCard({
//     super.key,
//     required this.image,
//     required this.smallImage,
//     required this.name,
//     required this.description,
//     required this.title
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final bool isDark = Theme.of(context).brightness == Brightness.dark;
//     final Color textColor = isDark ? Colors.white : Colors.black;
//     final Color secondaryTextColor = isDark ? Colors.white70 : Colors.black54;
//
//     return SizedBox(
//       width: 240,
//       height: 650,
//       child: Card(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         elevation: 4,
//         child: Column(
//           children: [
//             Stack(
//               clipBehavior: Clip.none,
//               children: [
//                 ClipRRect(
//                   borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
//                   child: Image.asset(
//                     image,
//                     height: 220,
//                     width: double.infinity,
//                     fit: BoxFit.contain,
//                   ),
//                 ),
//                 Positioned(
//                   top: 190,
//                   left: (240 / 2) - 30,
//                   child: CircleAvatar(
//                     radius: 30,
//                     backgroundImage: AssetImage(smallImage),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 40),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Column(
//                 children: [
//                   Text(
//                     title,
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontSize: 14,
//                       color: textColor,
//                       fontFamily: 'Roboto'
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Container(
//                     width: 60,
//                     height: 2,
//                     color: AppColors.orange,
//                   ),
//                   const SizedBox(height: 10),
//                   Text(
//                     name,
//                     style: TextStyle(
//                       fontWeight: FontWeight.w300,
//                       fontSize: 20,
//                       color: textColor,
//                         fontFamily: 'Playfair'
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Text(
//                     description,
//                     style: TextStyle(
//                       color: secondaryTextColor,
//                       fontSize: 12,
//                         fontFamily: 'Roboto'
//                     ),
//                   ),
//                   const SizedBox(height: 12),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       ElevatedButton(
//                         onPressed: () {},
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: isDark ? Colors.white : AppColors.darkGray,
//                           foregroundColor: isDark ? Colors.black : Colors.white,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(20),
//                           ),
//                           padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
//                         ),
//                         child: const Text(
//                           "FIND OUT MORE",
//                           style: TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.bold,
//                             fontFamily: 'Roboto',
//                           ),
//                         ),
//                       ),
//                     ],
//                   )
//
//
//
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// class DoctorCardAdjusted extends StatelessWidget {
//   final String image;
//   final String smallImage;
//   final String title;
//   final String name;
//   final String description;
//
//   const DoctorCardAdjusted({
//     super.key,
//     required this.image,
//     required this.smallImage,
//     required this.name,
//     required this.description,
//     required this.title
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final bool isDark = Theme.of(context).brightness == Brightness.dark;
//     final Color textColor = isDark ? Colors.white : Colors.black;
//     final Color secondaryTextColor = isDark ? Colors.white70 : Colors.black54;
//
//     return SizedBox(
//       width: 240,
//       height: 600,
//       child: Card(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         elevation: 4,
//         child: Column(
//           children: [
//             Stack(
//               clipBehavior: Clip.none,
//               children: [
//                 ClipRRect(
//                   borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
//                   child: Image.asset(
//                     image,
//                     height: 220,
//                     width: double.infinity,
//                     fit: BoxFit.contain,
//                   ),
//                 ),
//                 Positioned(
//                   top: 190,
//                   left: (240 / 2) - 30,
//                   child: CircleAvatar(
//                     radius: 30,
//                     backgroundImage: AssetImage(smallImage),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 40), // فرق أكبر يخلي الزرار ينزل
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Column(
//                 children: [
//                   Text(
//                     title,
//                     style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 14,
//                         color: textColor,
//                         fontFamily: 'Roboto'
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Container(
//                     width: 60,
//                     height: 2,
//                     color: AppColors.orange,
//                   ),
//                   const SizedBox(height: 10),
//                   Text(
//                     name,
//                     style: TextStyle(
//                         fontWeight: FontWeight.w300,
//                         fontSize: 20,
//                         color: textColor,
//                         fontFamily: 'Playfair'
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Text(
//                     description,
//                     style: TextStyle(
//                         color: secondaryTextColor,
//                         fontSize: 12,
//                         fontFamily: 'Roboto'
//                     ),
//                   ),
//                   const SizedBox(height: 30), // زيادة تحت الزرار
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       ElevatedButton(
//                         onPressed: () {},
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: isDark ? Colors.white : AppColors.darkGray,
//                           foregroundColor: isDark ? Colors.black : Colors.white,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(20),
//                           ),
//                           padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
//                         ),
//                         child: const Text(
//                           "FIND OUT MORE",
//                           style: TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.bold,
//                             fontFamily: 'Roboto',
//                           ),
//                         ),
//                       ),
//                     ],
//                   )
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//
//
//
// class DoctorsSection extends StatelessWidget {
//   const DoctorsSection({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final bool isDark = Theme.of(context).brightness == Brightness.dark;
//     final Color textColor = isDark ? Colors.white : Colors.black;
//     final Color secondaryTextColor = isDark ? Colors.white70 : Colors.black54;
//
//     return SingleChildScrollView(
//       child: Stack(
//         clipBehavior: Clip.none,
//         children: [
//           Column(
//             children: [
//               LayoutBuilder(
//                 builder: (context, constraints) {
//                   if (constraints.maxWidth < 800) {
//                     return Column(
//                       children: [
//                         Image.asset(
//                           AppAssets.docwalid,
//                           height: 300,
//                           fit: BoxFit.contain,
//                         ),
//                         const SizedBox(height: 20),
//                         buildTexts(textColor, secondaryTextColor, isDark),
//                       ],
//                     );
//                   } else {
//                     return Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Expanded(
//                           flex: 1,
//                           child: Image.asset(
//                             AppAssets.docwalid,
//                             height: 500,
//                             fit: BoxFit.contain,
//                           ),
//                         ),
//                         const SizedBox(width: 30),
//                         Expanded(
//                           flex: 2,
//                           child: Padding(
//                             padding: const EdgeInsets.only(top: 20),
//                             child: buildTexts(textColor, secondaryTextColor, isDark),
//                           ),
//                         ),
//                       ],
//                     );
//                   }
//                 },
//               ),
//               const SizedBox(height: 200),
//             ],
//           ),
//
//           Positioned(
//             bottom: -230,
//             left: 180,
//             right: 0,
//             child: SizedBox(
//               height: 500, // ارتفاع الكارت الجديد
//               child: SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: const [
//                     DoctorCardAdjusted(
//                       image: AppAssets.doc1,
//                       smallImage: AppAssets.icondrwalid,
//                       name: "Walid Hishalawy",
//                       description: "Podcasting operational change management inside of workflows to establish a framework.",
//                       title: 'FOUNDER / CHIEF SURGEON',
//                     ),
//                     SizedBox(width: 15),
//                     DoctorCard(
//                       image: AppAssets.doc2,
//                       smallImage: AppAssets.icondrs,
//                       name: "Anna Wilson",
//                       description: "Quickly disseminate superior deliverables whereas web-enabled applications. Quickly drive clicks-and-mortar catalysts.",
//                       title: 'ASSISTANT SURGEON',
//                     ),
//                     SizedBox(width: 15),
//                     DoctorCard(
//                       image: AppAssets.doc3,
//                       smallImage: AppAssets.icondrs,
//                       name: "Peggie Cannon",
//                       description: "Seamlessly visualize quality intellectual capital without superior collaboration and installed base portals.",
//                       title: 'LEAD NURSE',
//                     ),
//                     SizedBox(width: 15),
//                     DoctorCardAdjusted(
//                       image: AppAssets.doc4,
//                       smallImage: AppAssets.icondrs,
//                       name: "Hubert Jackson",
//                       description: "Energistically scale future-proof core competencies vis-a-vis impactful experiences with optimal networks.",
//                       title: 'NURSE',
//                     ),
//                   ],
//                 ),
//
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget buildTexts(Color textColor, Color secondaryTextColor, bool isDark) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           "INTRODUCING OUR TEAM",
//           style: TextStyle(
//             color: secondaryTextColor,
//             fontSize: 14,
//           ),
//         ),
//         const SizedBox(height: 10),
//         Container(
//           width: 60,
//           height: 2,
//           color: AppColors.orange,
//         ),
//         const SizedBox(height: 10),
//         RichText(
//           text: TextSpan(
//             children: [
//               const TextSpan(
//                 text: "Great Passion \n",
//                 style: TextStyle(
//                   fontFamily: 'PlayfairItalic',
//                   fontWeight: FontWeight.w700,
//                   color: Colors.orange,
//                   fontSize: 33,
//                 ),
//               ),
//               TextSpan(
//                 text: "for healing",
//                 style: TextStyle(
//                   color: textColor,
//                   fontSize: 28,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 12),
//         Text(
//           "Some up and coming trends are healthcare consolidations for independent healthcare "
//               "centers that face the same sort of hurricane season risks. High deductible health plans "
//               "are also expected to transpire along with a growth of independent practices.",
//           style: TextStyle(
//             color: isDark ? Colors.white : AppColors.darkGray,
//             fontSize: 14,
//           ),
//         ),
//         const SizedBox(height: 20),
//         Align(
//           alignment: Alignment.bottomCenter,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               Text(
//                 'Walid Eltahlawy',
//                 style: TextStyle(
//                   color: AppColors.orange,
//                   fontFamily: 'PlayfairItalic',
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               Text(
//                 'Cardiac transplant specialist',
//                 style: TextStyle(
//                   color: isDark ? Colors.white : Colors.black,
//                 ),
//               ),
//               Image.asset(
//                 isDark ? AppAssets.signaturedark : AppAssets.signaturelight,
//                 width: 150,
//                 height: 50,
//               )
//             ],
//           ),
//         ),
//         const SizedBox(height: 20),
//         Row(
//           children: [
//             Image.asset(AppAssets.team, height: 100),
//             const SizedBox(width: 10),
//             Expanded(
//               child: Text(
//                 'PROFESSIONAL TEAM \n Globally harness multimedia based \n collaboration and idea-sharing with \n backend products. Continually \n whiteboard superior opportunities.',
//                 style: TextStyle(
//                   fontSize: 10,
//                   fontFamily: "RobotoItalic",
//                   color: isDark ? Colors.white : Colors.black,
//                 ),
//               ),
//             ),
//             const SizedBox(width: 50),
//             Image.asset(AppAssets.heart, height: 100),
//             const SizedBox(width: 10),
//             Expanded(
//               child: Text(
//                 'SERVICES AND TECHNOLOGY \n Leverage agile frameworks to provide a\n robust synopsis for high level overviews.\n Iterative approaches to corporate\n strategy foster collaborative thinking.',
//                 style: TextStyle(
//                   fontSize: 10,
//                   fontFamily: "RobotoItalic",
//                   color: isDark ? Colors.white : Colors.black,
//                 ),
//               ),
//             ),
//           ],
//         )
//       ],
//     );
//   }
// }










/*
Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    DoctorCard(
                      image: AppAssets.doc1,
                      smallImage: AppAssets.icondrwalid,
                      name: "Walid Hishalawy",
                      description: "Podcasting operational change\nmanagement inside of workflows to \nestablish a framework.",
                      title: 'FOUNDER / CHIEF SURGEON',
                    ),
                    SizedBox(width: 15),
                    DoctorCard(
                      image: AppAssets.doc2,
                      smallImage: AppAssets.icondrs,
                      name: "Anna Wilson",
                      description: "Quickly disseminate superior deliverables\nwhereas web-enabled applications.\nQuickly drive clicks-and-mortar catalysts.",
                      title: 'ASSISTANT SURGEON',
                    ),
                    SizedBox(width: 15),
                    DoctorCard(
                      image: AppAssets.doc3,
                      smallImage: AppAssets.icondrs,
                      name: "Peggie Cannon",
                      description: "Seamlessly visualize quality intellectual\ncapital without superior collaboration and\ninstalled base portals.",
                      title: 'LEAD NURSE',
                    ),
                    SizedBox(width: 15),
                    DoctorCard(
                      image: AppAssets.doc4,
                      smallImage: AppAssets.icondrs,
                      name: "Hubert Jackson",
                      description: "Energistically scale future-proof core \ncompetencies vis-a-vis impactful\nexperiences with optimal networks.",
                      title: 'NURSE',
                    ),
                  ],
                ),
 */


/*
    ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.orange,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 30),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                    ),
                    onPressed: () {},
                    child: const Text(
                      "FIND OUT MORE",
                      style: TextStyle(fontSize: 12),
                    ),
                  )
 */
