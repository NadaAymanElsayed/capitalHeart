import 'package:capital_heart/core/constant/colors/app_colors.dart';
import 'package:flutter/material.dart';
import '../../../../../core/constant/assets/assets.dart';

// class BlogSection extends StatelessWidget {
//   const BlogSection({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Container(
//         width: 1100,
//         padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 RichText(
//                   text: TextSpan(
//                     text: "Capital Heart care ",
//                     style: Theme.of(context).textTheme.headlineMedium?.copyWith(
//                       color: Theme.of(context).brightness == Brightness.dark
//                           ? Colors.white
//                           : Colors.black,
//                       fontWeight: FontWeight.w100,
//                     ),
//                     children: const [
//                       TextSpan(
//                         text: "updates",
//                         style: TextStyle(color: Colors.orange,
//                             fontWeight: FontWeight.w800,
//                         fontFamily: 'Roboto'),
//
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 ElevatedButton(
//                   onPressed: () {},
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.grey[900],
//                     foregroundColor: Colors.white,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(30),
//                     ),
//                     padding:
//                     const EdgeInsets.symmetric(horizontal: 26, vertical: 14),
//                   ),
//                   child: const Text("VIEW ALL NEWS"),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 10),
//             Text(
//               "Read our latest news from the company or general medical news. Feel free to ask questions in comments for any news you find interesting.",
//               style: TextStyle(
//                 color: Theme.of(context).brightness == Brightness.dark
//                     ? Colors.white
//                     : Colors.black,
//                 fontSize: 16,
//                 fontFamily: 'Roboto',
//                 fontWeight: FontWeight.w400
//               ),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 20),
//             const SizedBox(height: 50),
//
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: const [
//                 Expanded(
//                   child: BlogCard(
//                     image: AppAssets.blog1,
//                     title: "Examination for kids",
//                     date: "February 5, 2018",
//                     author: "by Chase Franklin",
//                     description:
//                     "Interactively procrastinate high-payoff content without backward-compatible data. Quickly cultivate optimal processes and tactical architectures.",
//                     commentCount: 1,
//                   ),
//                 ),
//                 SizedBox(width: 20),
//                 Expanded(
//                   child: BlogCard(
//                     image: AppAssets.blog2,
//                     title: "Special offers for clients",
//                     date: "February 2, 2018",
//                     author: "by Chase Franklin",
//                     description:
//                     "Globally incubate standards compliant channels before scalable benefits. Quickly disseminate superior deliverables whereas web-enabled applications.",
//                     commentCount: 0,
//                   ),
//                 ),
//                 SizedBox(width: 20),
//                 Expanded(
//                   child: BlogCard(
//                     image: AppAssets.blog3,
//                     title: "New services available",
//                     date: "January 30, 2018",
//                     author: "by Chase Franklin",
//                     description:
//                     "Credibly reintermediate backend ideas for cross-platform models. Continually reintermediate integrated processes through technically sound intellectual capital.",
//                     commentCount: 2,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class BlogCard extends StatelessWidget {
//   final String image;
//   final String title;
//   final String date;
//   final String author;
//   final String description;
//   final int commentCount;
//
//   const BlogCard({
//     super.key,
//     required this.image,
//     required this.title,
//     required this.date,
//     required this.author,
//     required this.description,
//     required this.commentCount
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       color: Theme.of(context).brightness == Brightness.dark
//           ? Colors.white
//           : Colors.black,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(12),
//       ),
//       clipBehavior: Clip.antiAlias,
//       child: Stack(
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Image.asset(
//                 image,
//                 fit: BoxFit.cover,
//                 height: 180,
//                 width: double.infinity,
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       children: [
//                         const Icon(Icons.watch_later_outlined,
//                             size: 14, color: Colors.orange),
//                         const SizedBox(width: 5),
//                         Text(
//                           date,
//                           style: const TextStyle(color: Colors.grey, fontSize: 12),
//                         ),
//                         const SizedBox(width: 10),
//                         const Icon(Icons.person_4_outlined,
//                             size: 14, color: Colors.orange),
//                         const SizedBox(width: 5),
//                         Text(
//                           author,
//                           style: const TextStyle(color: Colors.grey, fontSize: 12),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 10),
//                     Text(
//                       title,
//                       style: TextStyle(
//                         color: Theme.of(context).brightness == Brightness.dark
//                             ? AppColors.darkGray
//                             : AppColors.white,
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     Text(
//                       description,
//                       style: const TextStyle(color: Colors.grey, fontSize: 14),
//                     ),
//                     const SizedBox(height: 20),
//                     Row(
//                       children: [
//                         Icon(Icons.local_offer, color: Colors.orange, size: 16),
//                         const SizedBox(width: 4),
//                         Text(
//                           "ANNOUNCEMENTS, DISCOUNTS",
//                           style: TextStyle(
//                             color: Theme.of(context).brightness == Brightness.dark
//                                 ? AppColors.darkGray2
//                                 : AppColors.white,
//                             fontSize: 12,
//                             letterSpacing: 1,
//                           ),
//                         ),
//                         const SizedBox(width: 8),
//                         Container(
//                           width: 1,
//                           height: 12,
//                           color: Colors.grey[600],
//                         ),
//                         const SizedBox(width: 8),
//                         Icon(Icons.chat_bubble_outline,
//                             color: Colors.orange, size: 16),
//                         const SizedBox(width: 4),
//                         Text(
//                           commentCount.toString(),
//                           style: TextStyle(
//                             color: Colors.grey[300],
//                             fontSize: 12,
//                           ),
//                         ),
//                       ],
//                     )
//                   ],
//                 ),
//               ),
//             ],
//           ),
//
//           Positioned(
//             top: 155, // مكانه بحيث يكون على الحد بين الصورة والمحتوى
//             left: 16, // يجي عاليسار
//             child: Container(
//               width: 40,
//               height: 40,
//               decoration: BoxDecoration(
//                 color: Colors.orange,
//                 shape: BoxShape.circle,
//
//               ),
//               child: const Icon(Icons.add, color: Colors.white, size: 20),
//             ),
//           ),
//         ],
//       ),
//     );
//
//   }
// }
