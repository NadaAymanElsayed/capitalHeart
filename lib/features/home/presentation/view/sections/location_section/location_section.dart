import 'dart:ui' as html;
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../../core/constant/assets/assets.dart';
import '../../../../../../core/constant/colors/app_colors.dart';
import 'InfoItem.dart';
import 'map_iframe.dart';
import 'dart:ui' as ui;
import 'dart:html';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

// الماب كـ Iframe
class MapIframe extends StatelessWidget {
  const MapIframe({super.key});

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      // ignore: undefined_prefixed_name
      ui.platformViewRegistry.registerViewFactory(
        'map-iframe',
            (int viewId) {
          final iframe = IFrameElement()
            ..src =
                "https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3453.366520241231!2d31.3366903!3d30.055026800000004!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x14583f51144f9cf3%3A0x1c85f20846c556f2!2sI%20BUSINESS%20park%20new%20capital!5e0!3m2!1sen!2seg!4v1756287144831!5m2!1sen!2seg"
            ..style.border = '0'
            ..style.width = '100%'
            ..style.height = '100%';

          return iframe;
        },
      );
    }
    return const HtmlElementView(viewType: 'map-iframe');
  }
}

// سكشن الموقع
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
          // الماب كخلفية
          GestureDetector(
            onTap: () async {
              final url = Uri.parse('https://maps.app.goo.gl/fQ479jM6N1YRUhi99?g_st=ipc');
              if (await canLaunchUrl(url)) {
                await launchUrl(url, mode: LaunchMode.externalApplication);
              } else {
                print('Could not launch $url');
              }
            },
            child: Image.asset(
              'assets/images/map.png',
              fit: BoxFit.cover,
              height: 1000,
            ),
          ),
          // الصندوق اللي فيه المعلومات
          Padding(
            padding: const EdgeInsets.only(left: 50.0),
            child: Container(
              width: 316,
              height: 500,
              margin: const EdgeInsets.only(left: 85),
              padding: const EdgeInsets.symmetric(horizontal: 32),
              color: (isDark ? Colors.black : Colors.white).withOpacity(0.9),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      height: 40,
                      padding: const EdgeInsets.symmetric(horizontal: 12), // مسافة داخل الزر
                      decoration: BoxDecoration(
                        color: Color(0x12F0EAE1),
                        // isDark ? Colors.grey[800] : Colors.grey[200], // لون الخلفية
                        borderRadius: BorderRadius.circular(30), // الانحناء
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: null, // القيمة الافتراضية null
                          hint: const Text("CHOOSE A Location",style: TextStyle(
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                            color: AppColors.white,
                          ),), // النص اللي يظهر أول
                          items: const [
                            DropdownMenuItem(value: "Option 1", child: Text("Option 1")),
                            DropdownMenuItem(value: "Option 2", child: Text("Option 2")),
                            DropdownMenuItem(value: "Option 3", child: Text("Option 3")),
                          ],
                          onChanged: (value) {
                            print("Selected: $value");
                          },
                        ),
                      ),
                    ),

                   SizedBox(height: 5,),
                    Text(
                      "WORKING HOURS",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.orange,
                        fontWeight: FontWeight.w800,
                        fontFamily: 'Playfair',
                        fontSize: 25
                      ),
                    ),
                    const SizedBox(height: 5),

                    _buildHourRow("MON - WED", "8.00 AM - 7.00 PM", isDark),
                    _buildHourRow("THU", "8.00 AM - 5.00 PM", isDark),
                    _buildHourRow("FRI", "8.00 AM - 5.00 PM", isDark),
                    _buildHourRow("SAT - SUN", "Closed", isDark),

                    const SizedBox(height: 5),

                    // رقم التليفون
                    InfoItem(
                      icon: Image.asset(AppAssets.locationPhone, width: 35, height: 41),
                      textColor: isDark ? Colors.white : Colors.black,
                      text1: 'CALL US ANYTIME',
                      text2: '+20 155 777 2331',
                    ),
                    const SizedBox(height: 10),
                    Divider(
                        color: isDark ? Colors.grey : Colors.black26,
                        thickness: 1,
                        height: 20),
                    const SizedBox(height: 5),

                    // العنوان
                    InfoItem(
                      icon: Image.asset(AppAssets.locationAddress, width: 35, height: 41),
                      textColor: isDark ? Colors.white : Colors.black,
                      text1: 'VISIT US ANYTIME',
                      text2: 'Medical City, R2 District\nNew Administrative Capital, Egypt',
                    ),
                    const SizedBox(height: 5),
                    Divider(
                        color: isDark ? Colors.grey : Colors.black26,
                        thickness: 1,
                        height: 20),
                    const SizedBox(height: 5),

                    // الحجز
                    InfoItem(
                      icon: Image.asset(AppAssets.locationHeart, width: 35, height: 41),
                      textColor: isDark ? Colors.white : Colors.black,
                      text1: 'BOOK AN APPOINTMENT',
                      text2: 'Click here to book an appointment at Medicare.',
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
            Text(day,
                style: TextStyle(
                  fontFamily: 'Roboto',
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    color: isDark ? Colors.white70 : Colors.black54)),
            Text(time,
                style: TextStyle(
                  fontFamily: 'Roboto',
                    fontWeight: FontWeight.w300,
                    fontSize: 13,
                    color: isDark ? Colors.white : Colors.black)),
          ],
        ),
        Divider(
            color: isDark ? Colors.white24 : Colors.black26, height: 20),
      ],
    );
  }
}

// لازم يكون عندك InfoItem و AppAssets معرفين قبل كده









