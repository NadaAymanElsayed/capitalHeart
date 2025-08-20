import 'package:capital_heart/core/constant/assets/assets.dart';
import 'package:capital_heart/core/constant/colors/app_colors.dart';
import 'package:flutter/material.dart';

class HelpSection extends StatelessWidget {
  const HelpSection({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color primaryTextColor = isDark ? AppColors.white : Colors.black;
    final Color secondaryTextColor = isDark ? Colors.white70 : Colors.black54;
    final Color containerBackground = isDark ? AppColors.gray : AppColors.darkGray1;

    return Container(
      color: isDark ? AppColors.gray : AppColors.darkGray1,
      padding: const EdgeInsets.all(40.0),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'SERVICES AT ONE GLANCE',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 16),
              RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                  children: [
                    TextSpan(
                      text: 'How can we\n',
                      style: TextStyle(color: primaryTextColor),
                    ),
                    const TextSpan(
                      text: 'Help you?',
                      style: TextStyle(color: AppColors.orange),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const SizedBox(
                width: 500,
                child: Text(
                  'Quality healthcare services delivered "where" patients live and work in order to help individuals, families and communities achieve and maintain optimal health.',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                    height: 1.6,
                  ),
                ),
              ),
              const SizedBox(height: 60),
            ],
          ),

          Positioned(
            top: 0,
            right: 0,
            child: Container(
              width: 300,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                border: Border.all(color: primaryTextColor, width: 2),
                borderRadius: BorderRadius.circular(12),
                color: containerBackground,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "BOOK WITHIN MINUTES",
                    style: TextStyle(
                      color: secondaryTextColor,
                      fontSize: 12,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.orange,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      'Consult our doctors',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Select the doctor you prefer to get a checkup and "
                        "book a visit with them in a matter of minutes. "
                        "Simply select from the list below.",
                    style: TextStyle(color: secondaryTextColor, fontSize: 14),
                  ),
                  const SizedBox(height: 20),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: containerBackground,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(6),
                        borderSide: BorderSide(color: primaryTextColor),
                      ),
                    ),
                    dropdownColor: containerBackground,
                    style: TextStyle(color: primaryTextColor),
                    hint: Text("CHOOSE A DOCTOR", style: TextStyle(color: primaryTextColor)),
                    items: const [
                      DropdownMenuItem(value: "doc1", child: Text("Dr. Walid Eltahlawy")),
                      DropdownMenuItem(value: "doc2", child: Text("Dr. Anna Wilson")),
                      DropdownMenuItem(value: "doc3", child: Text("Dr. Peggie Cannon")),
                      DropdownMenuItem(value: "doc4", child: Text("Dr. Hubert Jackson")),
                    ],
                    onChanged: (value) {},
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.orange,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'Book Appointment',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            top: 900,
            right: 50,
            child: InkWell(
              onTap: () {},
              child: Text(
                'Show More Services',
                style: TextStyle(color: AppColors.orange),
              ),
            ),
          )
        ],
      ),
    );
  }
}

// class HelpSection extends StatelessWidget {
//   const HelpSection({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     // تحديد الألوان حسب الموود
//     final bool isDark = Theme.of(context).brightness == Brightness.dark;
//     final Color primaryTextColor = isDark ? AppColors.white : Colors.black;
//     final Color secondaryTextColor = isDark ? Colors.white70 : Colors.black54;
//
//     return Stack(
//       children: [
//         ),
//         Positioned(
//           top: 300,
//           right: 50,
//           child: Container(
//             width: 300,
//             padding: const EdgeInsets.all(20),
//             decoration: BoxDecoration(
//               color: isDark ? AppColors.gray : AppColors.darkGray1,
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(color: primaryTextColor, width: 2),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   "BOOK WITHIN MINUTES",
//                   style: TextStyle(
//                     color: secondaryTextColor,
//                     fontSize: 12,
//                     letterSpacing: 1.2,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   "Consult our doctors",
//                   style: TextStyle(
//                     color: AppColors.orange,
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 Text(
//                   "Select the doctor you prefer to get a checkup and "
//                       "book a visit with them in a matter of minutes. "
//                       "Simply select from the list below.",
//                   style: TextStyle(color: secondaryTextColor, fontSize: 14),
//                 ),
//                 const SizedBox(height: 20),
//                 DropdownButtonFormField<String>(
//                   decoration: InputDecoration(
//                     filled: true,
//                     fillColor: isDark ? AppColors.gray : AppColors.darkGray1,
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(6),
//                       borderSide: BorderSide(color: primaryTextColor),
//                     ),
//                   ),
//                   dropdownColor: isDark ? AppColors.gray : AppColors.darkGray1,
//                   style: TextStyle(color: primaryTextColor),
//                   hint: Text("CHOOSE A DOCTOR", style: TextStyle(color: primaryTextColor)),
//                   items: const [
//                     DropdownMenuItem(value: "doc1", child: Text("Dr. Walid Eltahlawy")),
//                     DropdownMenuItem(value: "doc2", child: Text("Dr. Anna Wilson")),
//                     DropdownMenuItem(value: "doc3", child: Text("Dr. Peggie Cannon")),
//                     DropdownMenuItem(value: "doc4", child: Text("Dr. Hubert Jackson")),
//                   ],
//                   onChanged: (value) {},
//                 ),
//               ],
//             ),
//           ),
//         ),
//         Positioned(
//           top: 900,
//           right: 50,
//           child: InkWell(
//             onTap: () {},
//             child: Text(
//               'Show More Services',
//               style: TextStyle(color: AppColors.orange),
//             ),
//           ),
//         )
//       ],
//     );
//   }
// }
