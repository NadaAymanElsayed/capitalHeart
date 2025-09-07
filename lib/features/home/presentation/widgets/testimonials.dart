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
          height: 160,

          alignment: Alignment.topCenter,
          child: CircleAvatar(
            radius: 80,
            backgroundImage: AssetImage(testimonial.imagePath),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          testimonial.testimonial,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w500,
            color: textColor,
            fontSize: 14,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: 100,
          height: 2,
          color: Color.fromRGBO(255, 255, 255, 0.5),
        ),
        const SizedBox(height: 8),
        Text(
          testimonial.name,
          style: TextStyle(
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w500,
            color: textColor,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          testimonial.role,
          style: TextStyle(
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w400,
            color: textColor,
            fontSize: 12,
          ),
        ),
      ],
    ),
  );
}
