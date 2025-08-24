import 'package:flutter/material.dart';

class MedicalTeam extends StatelessWidget {
  final String imagePath;
  final double width;

  const MedicalTeam({
    super.key,
    required this.imagePath,
    this.width = 230,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: SizedBox(
        width: width,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: AspectRatio(
            aspectRatio: 1,
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
