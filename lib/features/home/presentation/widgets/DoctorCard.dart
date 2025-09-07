import 'package:flutter/material.dart';
import '../../../../core/constant/colors/app_colors.dart';
import '../../../../widgets/custom_button.dart';
import '../../domian/entities/doctor.dart';


class DoctorCard extends StatelessWidget {
  final Doctor doctor;
  final bool adjusted;

  const DoctorCard({super.key, required this.doctor, this.adjusted = false});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color textColor = isDark ? Colors.white : Colors.black;
    final Color secondaryTextColor = isDark ? Colors.white70 : Colors.black54;

    return SizedBox(
      width: 240,
      height: adjusted ? 650 : 700,
      child: Card(
        color: AppColors.liteBlack,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 4,
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Image.asset(
                  doctor.image,
                  height: 240,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 210,
                  left: (240 / 2) - 30,
                  child: CircleAvatar(
                    radius: 30,
                    backgroundImage: AssetImage(doctor.smallImage),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Text(
                    doctor.title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: textColor,
                      fontFamily: 'Roboto',
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(width: 60, height: 2, color: AppColors.orange),
                  const SizedBox(height: 10),
                  Text(
                    doctor.name,
                    style: TextStyle(
                      fontWeight: FontWeight.w300,
                      fontSize: 20,
                      color: textColor,
                      fontFamily: 'Playfair',
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    doctor.description,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: secondaryTextColor,
                      fontSize: 12,
                      fontFamily: 'Roboto',
                    ),
                  ),
                  const SizedBox(height: 30),
                  CustomButton(
                    text: "FIND OUT MORE",
                    fontSize: 14,
                    fontFamily: 'Roboto',
                    fontWeight: FontWeight.w700,
                    backgroundColor: isDark ? Colors.white : AppColors.liteBlack,
                    textColor: isDark ? Colors.black : Colors.white,
                    onPressed: () {},
                  ),

                  // ElevatedButton(
                  //   onPressed: () {},
                  //   style: ElevatedButton.styleFrom(
                  //     backgroundColor: isDark ? Colors.white : AppColors.liteBlack,
                  //     foregroundColor: isDark ? Colors.black : Colors.white,
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(20),
                  //     ),
                  //     padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                  //   ),
                  //   child: const Text(
                  //     "FIND OUT MORE",
                  //     style: TextStyle(
                  //       fontSize: 14,
                  //       fontWeight: FontWeight.bold,
                  //       fontFamily: 'Roboto',
                  //     ),
                  //   ),
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

