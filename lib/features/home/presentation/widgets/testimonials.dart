import 'package:flutter/material.dart';

import '../../domian/entities/testimonial.dart';

Widget buildTestimonialCard({
  required Testimonial testimonial,
  required Color textColor,
  required Color accentColor,
}) {
  return Container(
    width: 250,
    child: Column(
      children: [
        Container(
          height: 120,
          alignment: Alignment.topCenter,
          child: CircleAvatar(
            radius: 60,
            backgroundImage: AssetImage(testimonial.imagePath),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          testimonial.testimonial,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: textColor,
            fontSize: 14,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: 60,
          height: 2,
          color: accentColor,
        ),
        const SizedBox(height: 8),
        Text(
          testimonial.name,
          style: TextStyle(
            color: textColor,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          testimonial.role,
          style: TextStyle(
            color: textColor,
            fontSize: 12,
          ),
        ),
      ],
    ),
  );
}
