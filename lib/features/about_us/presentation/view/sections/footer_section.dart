import 'package:capital_heart/core/constant/colors/app_colors.dart';
import 'package:flutter/material.dart';
import '../widgets/footer_section/Footer_bottom_text.dart';
import '../widgets/footer_section/Footer_top_row.dart';
import '../widgets/footer_section/footer_data.dart';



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











