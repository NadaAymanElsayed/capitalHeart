import 'package:capital_heart/core/constant/colors/app_colors.dart';
import 'package:flutter/material.dart';
import '../../domian/entities/service.dart';

class InfoItemWidget extends StatelessWidget {
  final String? imagePath;
  final List<InfoRowData> rows;
  final double leadingSize;
  final double rowSpacing;


  const InfoItemWidget({
    super.key,
    this.imagePath,
    required this.rows,
    this.leadingSize = 40,
    this.rowSpacing = 16,

  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (imagePath != null)
          Transform.translate(
            offset: const Offset(0, -15),
            child: Container(
              width: double.infinity, // عرض كامل
              height: 210,
              color: Colors.transparent,
              child: Image.asset(
                imagePath!,
                fit: BoxFit.cover,
              ),
            ),
          ),



        const SizedBox(height: 25),
        ...rows.map((row) {
          return Padding(
            padding: EdgeInsets.only(bottom: rowSpacing, left: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (row.leadingImagePath != null)
                  Image.asset(
                    row.leadingImagePath!,
                    width: leadingSize,
                    height: leadingSize,
                    fit: BoxFit.cover,
                  )
                else
                  SizedBox(width: leadingSize, height: leadingSize),
                const SizedBox(width: 9),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          row.subtitle,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          row.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ],
    );
  }
}
