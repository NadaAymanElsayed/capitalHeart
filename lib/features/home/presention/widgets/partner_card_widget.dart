import 'package:flutter/material.dart';

import '../../domian/entities/Partner.dart';

class PartnerCardWidget extends StatelessWidget {
  final Partner partner;

  const PartnerCardWidget({super.key, required this.partner});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(partner.imagePath, height: 50),
          const SizedBox(height: 5),
          if (partner.name.isNotEmpty)
            Text(
              partner.name,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
        ],
      ),
    );
  }
}
