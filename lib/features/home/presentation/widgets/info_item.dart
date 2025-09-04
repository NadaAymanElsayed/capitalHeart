import 'package:flutter/material.dart';

import '../../domian/entities/service.dart';

class InfoItemWidget extends StatelessWidget {
  final String? imagePath;
  final List<InfoRowData> rows; // لازم تكون required وغير nullable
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
            offset: const Offset(0, -15), // يرفع الصورة 20 بكسل للأعلى
            child: SizedBox(
              height: 200,
              width: double.infinity,
              child: ClipRRect(
                child: Image.asset(
                  imagePath!,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

        const SizedBox(height: 25),
        ...rows.map((row) {
          return Padding(
            padding: EdgeInsets.only(bottom: rowSpacing),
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
                const SizedBox(width: 12),
                Expanded(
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
              ],
            ),
          );
        }).toList(),
      ],
    );
  }
}
