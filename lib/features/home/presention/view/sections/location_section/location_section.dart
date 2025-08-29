import 'package:flutter/material.dart';
import '../../../../../../core/constant/assets/assets.dart';
import 'InfoItem.dart';
import 'map_iframe.dart';


class LocationSection extends StatelessWidget {
  const LocationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: 500,
      color: isDark ? Colors.black : Colors.white, // لون الخلفية ديناميكي
      child: Stack(
        children: [
          // الخريطة كخلفية
          const Positioned.fill(
            child: IgnorePointer(
              ignoring: true,
              child: MapIframe(),
            ),
          ),


          Padding(
            padding: const EdgeInsets.only(left: 50.0),
            child: Container(
              width: 320,
              height: double.infinity,
              margin: const EdgeInsets.only(left: 40),
              padding: const EdgeInsets.symmetric(horizontal: 32),
              color: (isDark ? Colors.black : Colors.white).withOpacity(0.9),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    Text(
                      "WORKING HOURS",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),

                    _buildHourRow("MON - WED", "8.00 AM - 7.00 PM", isDark),
                    _buildHourRow("THU", "8.00 AM - 5.00 PM", isDark),
                    _buildHourRow("FRI", "8.00 AM - 5.00 PM", isDark),
                    _buildHourRow("SAT - SUN", "Closed", isDark),

                    const SizedBox(height: 20),

                    // رقم التليفون
                    InfoItem(
                      icon: Image.asset(AppAssets.locationPhone, width: 35, height: 41),
                      text: "CALL US ANYTIME\n+20 155 777 2331",
                      textColor: isDark ? Colors.white : Colors.black,
                    ),
                    const SizedBox(height: 10),
                    Divider(color: isDark ? Colors.grey : Colors.black26, thickness: 1, height: 20),
                    const SizedBox(height: 10),

                    // العنوان
                    InfoItem(
                      icon: Image.asset(AppAssets.locationAddress, width: 35, height: 41),
                      text: "VISIT US ANYTIME\nMedical City, R2 District\nNew Administrative Capital, Egypt",
                      textColor: isDark ? Colors.white : Colors.black,
                    ),
                    const SizedBox(height: 10),
                    Divider(color: isDark ? Colors.grey : Colors.black26, thickness: 1, height: 20),
                    const SizedBox(height: 10),

                    // الحجز
                    InfoItem(
                      icon: Image.asset(AppAssets.locationHeart, width: 35, height: 41),
                      text: "BOOK AN APPOINTMENT\nClick here to book an appointment at Medicare.",
                      textColor: isDark ? Colors.white : Colors.black,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHourRow(String day, String time, bool isDark) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(day, style: TextStyle(color: isDark ? Colors.white70 : Colors.black54)),
            Text(time, style: TextStyle(color: isDark ? Colors.white : Colors.black)),
          ],
        ),
        Divider(color: isDark ? Colors.white24 : Colors.black26, height: 20),
      ],
    );
  }
}








