import 'package:flutter/material.dart';

class FooterBottomText extends StatelessWidget {
  const FooterBottomText({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(left: 130, right: 125),
      child: Column(
        children: [
          Divider(
            color: Color(0x14FFFFFF), // لون الخط
            thickness: 1.160,        // سماكة الخط
            height: 20,          // المسافة العمودية حول الخط
          ),
          SizedBox(height: 10,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Copyright by BoldThemes 2018. All rights reserved.",
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
              Text(
                "LOCATION   CONTACT US   SERVICES   BACK TO PAGE TOP",
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

