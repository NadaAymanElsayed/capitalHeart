import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../../../core/constant/assets/assets.dart';
import '../../../../../../core/constant/colors/app_colors.dart';

class FooterTopRow extends StatelessWidget {
  const FooterTopRow({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(left: 75, right: 130),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(width: 60),
          Expanded(
            flex: 2,
            child: Container(
              height: 60,
              color: isDark ? AppColors.orange : Colors.white,
              child: Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Image.asset(
                    isDark ? AppAssets.logo2 : AppAssets.logo,
                    height: 60,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),

          // الجزء الثاني: النصوص
          Expanded(
            flex: 2,
            child: Container(
              height: 60,
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    "WE CARE, ",
                    style: TextStyle(
                      color: Colors.black,
                        fontFamily: 'Playfair',
                        fontSize: 21,
                        fontWeight: FontWeight.w600
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "WE CAN",
                    style: TextStyle(
                      color: AppColors.orange,
                        fontFamily: 'Playfair',
                      fontSize: 21,
                      fontWeight: FontWeight.w600
                    ),
                  ),
                ],
              ),
            ),
          ),


          Expanded(
            flex: 3,
            child: Container(
              height: 60,
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const FaIcon(FontAwesomeIcons.facebook, color: AppColors.black),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const FaIcon(FontAwesomeIcons.twitter, color: AppColors.black),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const FaIcon(FontAwesomeIcons.instagram, color: AppColors.black),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const FaIcon(FontAwesomeIcons.linkedin, color: AppColors.black),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const FaIcon(FontAwesomeIcons.youtube, color: AppColors.black),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const FaIcon(FontAwesomeIcons.tiktok, color: AppColors.black),
                  ),
                ],
              ),
            ),
          ),

        ],
      ),
    );
  }
}