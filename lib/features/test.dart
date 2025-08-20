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
//     required this.title,
//     required this.name,
//     required this.description,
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
//       height: 420, // زيادة ارتفاع الكارت ليتسع للزر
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
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//                 Positioned(
//                   bottom: -30,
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
//               padding: const EdgeInsets.symmetric(horizontal: 12.0),
//               child: Column(
//                 children: [
//                   Text(
//                     title,
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontSize: 14,
//                       color: AppColors.orange,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     name,
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontSize: 14,
//                       color: textColor,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     description,
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       color: secondaryTextColor,
//                       fontSize: 12,
//                     ),
//                   ),
//                   const SizedBox(height: 12),
//                   ElevatedButton(
//                     onPressed: () {},
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: AppColors.orange,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
//                     ),
//                     child: const Text(
//                       "Contact",
//                       style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
