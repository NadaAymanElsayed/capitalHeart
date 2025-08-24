import 'dart:async';
import 'package:capital_heart/core/constant/assets/assets.dart';
import 'package:flutter/material.dart';

// class PartnersSection extends StatefulWidget {
//   const PartnersSection({super.key});
//
//   @override
//   State<PartnersSection> createState() => _PartnersSectionState();
// }
//
// class _PartnersSectionState extends State<PartnersSection> {
//   final ScrollController _scrollController = ScrollController();
//   late Timer _timer;
//   double scrollSpeed = 1;
//
//   final List<Map<String, String>> logos = [
//     {"image": AppAssets.partnerSection1, "text": " "},
//     {"image": AppAssets.partnerSection2, "text": " "},
//     {"image": AppAssets.partnerSection3, "text": " "},
//     {"image": AppAssets.partnerSection4, "text": " "},
//     {"image": AppAssets.partnerSection5, "text": " "},
//     {"image": AppAssets.logo, "text": "Logo 6"},
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) => startScrolling());
//   }
//
//   void startScrolling() {
//     _timer = Timer.periodic(const Duration(milliseconds: 16), (timer) {
//       if (_scrollController.hasClients) {
//         double maxScroll = _scrollController.position.maxScrollExtent;
//         double current = _scrollController.offset + scrollSpeed;
//
//         if (current >= maxScroll) {
//           _scrollController.jumpTo(0);
//         } else {
//           _scrollController.jumpTo(current);
//         }
//       }
//     });
//   }
//
//   @override
//   void dispose() {
//     _timer.cancel();
//     _scrollController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 100,
//       child: ListView.builder(
//         controller: _scrollController,
//         scrollDirection: Axis.horizontal,
//         itemCount: logos.length * 2, //  عشان نكررهم للتأثير المستمر
//         itemBuilder: (context, index) {
//           final logo = logos[index % logos.length];
//           return Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 30),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Image.asset(logo["image"]!, height: 50),
//                 const SizedBox(height: 5),
//                 Text(
//                   logo["text"]!,
//                   style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }








