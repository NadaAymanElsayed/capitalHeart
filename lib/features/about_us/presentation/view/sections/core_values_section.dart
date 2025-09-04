import 'package:capital_heart/core/constant/colors/app_colors.dart';
import 'package:flutter/material.dart';
import '../widgets/core_values_section/core_value_item.dart';
import '../widgets/core_values_section/core_values_data.dart';


class CoreValuesSection extends StatelessWidget {
  const CoreValuesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    List<Widget> rows = [];
    for (var i = 0; i < CoreValuesData.values.length; i += 3) {
      List<Widget> rowItems = [];
      for (var j = i; j < i + 3 && j < CoreValuesData.values.length; j++) {
        final item = CoreValuesData.values[j];
        rowItems.add(CoreValueItem(
          icon: item["icon"]!,
          title: item["title"]!,
          text: item["text"]!,
          isDark: isDark,
        ));
        if (j < i + 2 && j < CoreValuesData.values.length - 1) {
          rowItems.add(const SizedBox(width: 40));
        }
      }
      rows.add(Row(crossAxisAlignment: CrossAxisAlignment.start, children: rowItems));
      rows.add(const SizedBox(height: 30));
    }

    return Container(
      height: 726,
      width: double.infinity,
      color: isDark ? Colors.black : Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 60),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 50),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "MEDICAL EXCELLENCE, COMPASSIONATE CARE",
              style: TextStyle(
                fontFamily: 'Roboto',
                color: isDark ? AppColors.gray : Colors.black54,
                fontWeight: FontWeight.w400,
                fontSize: 14,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 10),
            Container(width: 60, height: 2, color: Colors.orange),
            const SizedBox(height: 10),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "What we stand for?\n",
                    style: TextStyle(
                      fontFamily: 'Playfair',
                      color: isDark ? Colors.white : Colors.black,
                      fontSize: 28,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  TextSpan(
                    text: "Our core values",
                    style: TextStyle(
                      fontFamily: 'Playfair',
                      color: Colors.orange,
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              "Completely synergize resource taxing relationships via premier niche markets.\nProfessionally cultivate one-to-one customer service with robust ideas.",
              style: TextStyle(
                fontFamily: 'Playfair',
                color: isDark ? Colors.grey[400] : Colors.black87,
                fontWeight: FontWeight.w400,
                fontSize: 16,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 40),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: rows,
            ),
          ],
        ),
      ),
    );
  }
}




