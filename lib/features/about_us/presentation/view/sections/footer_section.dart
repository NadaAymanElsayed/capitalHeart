import 'package:capital_heart/core/constant/assets/assets.dart';
import 'package:capital_heart/core/constant/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../widgets/footer_section/Footer_bottom_text.dart';
import '../widgets/footer_section/Footer_top_row.dart';
import '../widgets/footer_section/footer_data.dart';


// ================= FooterSectionAboutUs =================
class FooterSectionAboutUs extends StatelessWidget {
  const FooterSectionAboutUs({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      color: isDark ? Colors.black : AppColors.orange,
      height: 400,
      child: Column(
        children: const [
          FooterTopRow(),
          SizedBox(height: 16),
          FooterLinksAndContact(),
          SizedBox(height: 16),
          FooterBottomText(),
        ],
      ),
    );
  }
}






// class FooterSectionAboutUs extends StatelessWidget {
//   const FooterSectionAboutUs({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//
//     return Container(
//       width: double.infinity,
//       color: AppColors.orange,
//       height: 400,
//       child: Column(
//         children: [
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               SizedBox(width: 60,),
//               Expanded(
//                 flex: 1,
//                 child: Container(
//                   height: 60,
//                   color: Colors.white,
//                   child: Align(
//                     alignment: Alignment.topLeft,
//                     child: Padding(
//                       padding: const EdgeInsets.only(left: 8.0),
//                       child: Image.asset(
//                         AppAssets.logo,
//                         height: 60,
//                         fit: BoxFit.contain,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//
//               Expanded(
//                 flex: 1,
//                 child: Container(
//                   height: 60,
//                   color: Colors.white,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: const [
//                       Text(
//                         "WE CARE, ",
//                         style: TextStyle(
//                           color: Colors.black,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 14,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                       SizedBox(height: 6),
//                       Text(
//                         "WE CAN",
//                         style: TextStyle(
//                           color: Colors.black54,
//                           fontSize: 12,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//
//               // الجزء الثالث: الأيقونات
//               Expanded(
//                 flex: 1,
//                 child: Container(
//                   height: 60,
//                   color: Colors.white,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       IconButton(
//                         onPressed: () {},
//                         icon: const FaIcon(FontAwesomeIcons.facebook, color: AppColors.orange),
//                       ),
//                       IconButton(
//                         onPressed: () {},
//                         icon: const FaIcon(FontAwesomeIcons.twitter, color: AppColors.orange),
//                       ),
//                       IconButton(
//                         onPressed: () {},
//                         icon: const FaIcon(FontAwesomeIcons.instagram, color: AppColors.orange),
//                       ),
//                       IconButton(
//                         onPressed: () {},
//                         icon: const FaIcon(FontAwesomeIcons.linkedin, color: AppColors.orange),
//                       ),
//                       IconButton(
//                         onPressed: () {},
//                         icon: const FaIcon(FontAwesomeIcons.youtube, color: AppColors.orange),
//                       ),
//
//                     ],
//                   ),
//                 ),
//               ),
//               SizedBox(width: 50,)
//             ],
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Expanded(
//                       flex: 2,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           buildFooterRow(["Home"]),
//                           buildFooterRow([
//                             "About Us",
//                             "General information",
//                             "Team",
//                             "Doctor’s profile",
//                             "Galleries",
//                             "Working hours",
//                             "Appointments",
//                             "Contact us",
//                           ]),
//                           buildFooterRow([
//                             "Services",
//                             "Heart surgery",
//                             "Heart transplant",
//                             "Valve diseases",
//                             "Valve prolapse",
//                             "Artery angioplasty",
//                             "Pacemaker",
//                           ]),
//                           buildFooterRow([
//                             "Overview",
//                             "Departments",
//                             "Procedures",
//                             "Cost calculator",
//                             "FAQ",
//                             "Testimonials",
//                             "Pricing",
//                           ]),
//                           buildFooterRow(["News"]),
//                           buildFooterRow(["Portfolio", "Portfolio", "Projects"]),
//                           buildFooterRow(["Contact Us"]),
//                         ],
//                       ),
//                     ),
//
//                     const SizedBox(width: 40),
//
//                     Expanded(
//                       flex: 1,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.end,
//                         children: [
//                           Text(
//                             '+20 155 777 2331',
//                             style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 40,
//                                 fontWeight: FontWeight.w600,
//                                 fontFamily: 'Roboto'
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           const Divider(
//                             color: Colors.grey,
//                             thickness: 1,
//                             height: 20,
//                           ),
//                           const SizedBox(height: 8),
//                           Row(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Image.asset(
//                                 AppAssets.phoneW,
//                                 height: 41,
//                                 width: 41,
//                               ),
//                               const SizedBox(width: 20),
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: const [
//                                     Text(
//                                       "24/7 EMERGENCY Contact",
//                                       style: TextStyle(
//                                         color: Colors.white70,
//                                         fontFamily: 'Playfair',
//                                         fontSize: 14,
//                                       ),
//                                     ),
//                                     SizedBox(height: 8),
//                                     Text(
//                                       'Call us now if you are in a medical emergency need, we will reply swiftly and provide you with a medical aid.',
//                                       style: TextStyle(
//                                         color: AppColors.white,
//                                         fontSize: 13,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 const SizedBox(height: 40),
//
//                 const Divider(
//                   color: Colors.grey,
//                   thickness: 1,
//                   height: 20,
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: const [
//                     Text(
//                       "Copyright by BoldThemes 2018. All rights reserved.",
//                       style: TextStyle(
//                         color: Colors.white70,
//                         fontSize: 12,
//                       ),
//                     ),
//                     Text(
//                       "LOCATION   CONTACT US   SERVICES   BACK TO PAGE TOP",
//                       style: TextStyle(
//                         color: Colors.white70,
//                         fontSize: 12,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//   Widget buildFooterRow(List<String> items) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 1),
//       child: Wrap(
//         spacing: 10,
//         runSpacing: 8,
//         children: items
//             .map((text) => Text(
//           text,
//           style: const TextStyle(color: Colors.white, fontSize: 14),
//         ))
//             .toList(),
//       ),
//     );
//   }
// }




