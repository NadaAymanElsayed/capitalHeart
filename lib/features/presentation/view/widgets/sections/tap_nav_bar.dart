import 'package:flutter/material.dart';
import '../../../../../core/constant/assets/assets.dart';
import '../../../../../main.dart';

// class TopNavBar extends StatelessWidget {
//   final VoidCallback onThemeChanged;
//   const TopNavBar({super.key, required this.onThemeChanged});
//
//   @override
//   Widget build(BuildContext context) {
//     final bool desktop = isDesktop(context);
//     final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
//
//     return Container(
//       color: Theme.of(context).scaffoldBackgroundColor.withOpacity(0.25),
//       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//       child: Row(
//         children: [
//           Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               const SizedBox(width: 40),
//               Image.asset(AppAssets.logo),
//             ],
//           ),
//           const Spacer(),
//           if (desktop) ...[
//             _NavLink(text: 'Home', isDarkMode: isDarkMode),
//             _NavLink(text: 'About us', isDarkMode: isDarkMode),
//             _NavLink(text: 'Services', isDarkMode: isDarkMode),
//             _NavLink(text: 'Pages', isDarkMode: isDarkMode),
//             _NavLink(text: 'News', isDarkMode: isDarkMode),
//             _NavLink(text: 'Portfolio', isDarkMode: isDarkMode),
//             _NavLink(text: 'Shop', isDarkMode: isDarkMode),
//             const SizedBox(width: 12),
//             IconButton(
//               onPressed: onThemeChanged,
//               icon: Icon(
//                 isDarkMode ? Icons.dark_mode : Icons.light_mode,
//                 color: isDarkMode ? Colors.white : Colors.black,
//               ),
//             ),
//             IconButton(
//               onPressed: () {
//                 // تغيير اللغة
//               },
//               icon: Icon(Icons.language, color: isDarkMode ? Colors.white : Colors.black),
//             ),
//             const SizedBox(width: 12),
//             const _PrimaryCTA(text: 'Book an appointment'),
//           ] else ...[
//             const _PrimaryCTA(text: 'Book'),
//             const SizedBox(width: 8),
//             Container(
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.08),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: IconButton(
//                 onPressed: () {},
//                 icon: const Icon(Icons.menu, color: Colors.white),
//               ),
//             ),
//           ],
//         ],
//       ),
//     );
//   }
// }
//
// class _NavLink extends StatelessWidget {
//   final String text;
//   final bool isDarkMode;
//   const _NavLink({required this.text, required this.isDarkMode});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 12.0),
//       child: Text(
//         text,
//         style: TextStyle(
//           color: isDarkMode ? Colors.white : Colors.black,
//           fontSize: 14,
//           fontWeight: FontWeight.w600,
//         ),
//       ),
//     );
//   }
// }



// class _TopNavBarState extends State<TopNavBar> {
//   bool isDarkMode = false; // حالة الوضع الليلي
//
//   @override
//   Widget build(BuildContext context) {
//     final bool desktop = isDesktop(context);
//
//     return Container(
//       color: Colors.black.withOpacity(0.25),
//       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//       child: SafeArea(
//         bottom: false,
//         child: Padding(
//           padding: const EdgeInsets.only(left: 70.0, right: 70.0),
//           child: Row(
//             children: [
//               Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   const SizedBox(width: 40),
//                   Image.asset(AppAssets.logo),
//                 ],
//               ),
//               const Spacer(),
//               if (desktop) ...[
//                 const _NavLink(text: 'Home'),
//                 const _NavLink(text: 'About us'),
//                 const _NavLink(text: 'Services'),
//                 const _NavLink(text: 'Pages'),
//                 const _NavLink(text: 'News'),
//                 const _NavLink(text: 'Portfolio'),
//                 const _NavLink(text: 'Shop'),
//                 const SizedBox(width: 12),
//                 IconButton(
//                   onPressed: () {
//                     setState(() {
//                       isDarkMode = !isDarkMode;
//                       // هنا ممكن تضيف تغيير الثيم في App-level
//                     });
//                   },
//                   icon: Icon(
//                     isDarkMode ? Icons.dark_mode : Icons.light_mode,
//                     color: Colors.white,
//                   ),
//                 ),
//                 IconButton(
//                   onPressed: () {
//                     // هنا ممكن تضيف تغيير اللغة
//                   },
//                   icon: const Icon(Icons.language, color: Colors.white),
//                 ),
//               ] else ...[
//                 const _PrimaryCTA(text: 'Book'),
//                 const SizedBox(width: 8),
//                 Container(
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.08),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: IconButton(
//                     onPressed: () {},
//                     icon: const Icon(Icons.menu, color: Colors.white),
//                   ),
//                 ),
//               ],
//               const _PrimaryCTA(text: 'Book an appointment'),
//               const SizedBox(width: 12),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


class _PrimaryCTA extends StatelessWidget {
  final String text;
  const _PrimaryCTA({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFFF8A00),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.calendar_month, color: Colors.white, size: 18),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
