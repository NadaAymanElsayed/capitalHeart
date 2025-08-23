import 'package:capital_heart/core/constant/assets/assets.dart';
import 'package:flutter/material.dart';

class PartnersSection extends StatelessWidget {
  const PartnersSection({super.key});

  @override
  Widget build(BuildContext context) {
    final partnerLogos = [
      AppAssets.partnerSection1,
      AppAssets.partnerSection2,
      AppAssets.partnerSection3,
      AppAssets.partnerSection4,
      AppAssets.partnerSection5,
      AppAssets.logo,
    ];

    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "OUR SUCCESS PARTNERS",
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.grey[600],
              letterSpacing: 1.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 40),

          Wrap(
            alignment: WrapAlignment.center,
            spacing: 40,
            runSpacing: 30,
            children: [
              for (final logo in partnerLogos)
                SizedBox(
                  height: 60,
                  child: Image.asset(
                    logo,
                    fit: BoxFit.contain,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
