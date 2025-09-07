import 'package:flutter/material.dart';

class InfoItem extends StatelessWidget {
  final Widget icon;
  final String text1;
  final String text2;
  final Color textColor;

  const InfoItem({
    super.key,
    required this.icon,
    required this.text1,
    required this.text2,
    this.textColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        icon,
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                text1,
                style: TextStyle(
                  color: textColor,
                  fontFamily: 'Playfair',
                  fontWeight: FontWeight.w700,
                  fontSize: 14
                ),
              ),
              Text(
                text2,
                style: TextStyle(
                  color: textColor,
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.w400,
                    fontSize: 13
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// Row(
//   children: [
//     Image.asset(AppAssets.locationPhone, width: 35, height: 41),
//     SizedBox(width: 5),
//     Column(
//       children: [Text('  CALL US ANYTIME', style: TextStyle(
//         fontFamily: 'Playfair',
//         fontWeight: FontWeight.w700,
//         fontSize: 14
//       ),),
//       Text('20 155 777 2331',style: TextStyle(
//
//       ),)],
//     )
//   ],
// ),