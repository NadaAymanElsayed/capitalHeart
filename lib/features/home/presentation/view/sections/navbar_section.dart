import 'dart:math' as math;
import 'package:capital_heart/features/about_us/presentation/view/about_us.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/constant/assets/assets.dart';
import '../../../../../main.dart';
import '../../../../../widgets/custom_button.dart';
import '../../../../sign_up/sign_up.dart';
import '../../cubit/navbar/navbar_cubit.dart';
import '../../cubit/theme/theme_cubit.dart';
import '../../widgets/navbar.dart';


class TopNavBar extends StatelessWidget {
  const TopNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final bool desktop = isDesktop(context);
    final navState = context.watch<NavBarCubit>().state;
    final isDarkMode = context.watch<ThemeCubit>().state.isDarkMode;

    return Container(
      width: double.infinity,
      height: 80,
      color: isDarkMode ? Colors.black : Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          const SizedBox(width: 120),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(width: 20),
              Image.asset(AppAssets.logo, height: 40),
            ],
          ),
          const Spacer(),

          if (desktop) ...[
            NavLink(
              text: 'Home',
              isDarkMode: isDarkMode,
              isSelected: navState.selectedIndex == 0,
              onTap: () => context.read<NavBarCubit>().setSelectedIndex(0),
            ),
            NavLink(
              text: 'About us',
              isDarkMode: isDarkMode,
              isSelected: navState.selectedIndex == 1,
              onTap: () => context.read<NavBarCubit>().setSelectedIndex(1),
            ),
            NavLink(
              text: 'Services',
              isDarkMode: isDarkMode,
              isSelected: navState.selectedIndex == 2,
              onTap: () => context.read<NavBarCubit>().setSelectedIndex(2),
            ),
            NavLink(
              text: 'Overview',
              isDarkMode: isDarkMode,
              isSelected: navState.selectedIndex == 3,
              onTap: () => context.read<NavBarCubit>().setSelectedIndex(3),
            ),
            NavLink(
              text: 'News',
              isDarkMode: isDarkMode,
              isSelected: navState.selectedIndex == 4,
              onTap: () => context.read<NavBarCubit>().setSelectedIndex(4),
            ),
            NavLink(
              text: 'Portfolio',
              isDarkMode: isDarkMode,
              isSelected: navState.selectedIndex == 5,
              onTap: () => context.read<NavBarCubit>().setSelectedIndex(5),
            ),
            NavLink(
              text: 'Contact Us',
              isDarkMode: isDarkMode,
              isSelected: navState.selectedIndex == 6,
              onTap: () => context.read<NavBarCubit>().setSelectedIndex(6),
            ),

          const SizedBox(width: 10),

          CustomButton(
            text: "Sign Up",
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w700,
            fontSize: 14,
            backgroundColor: Colors.white,
            textColor: Colors.black,
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const SignUpPage()));
            },
          ),

          const SizedBox(width: 10),

          CustomButton(
            text: "Book an Appointment",
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w700,
            fontSize: 14,
            backgroundColor: Colors.orange,
            textColor: Colors.white,
            onPressed: () {
              // Navigator.push(context, MaterialPageRoute(builder: (_) => const BookingPage()));
            },
          ),
            // Popup Menu
            PopupMenuButton<int>(
              icon: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(width: 20, height: 2, color: isDarkMode ? Colors.white : Colors.black),
                  const SizedBox(height: 4),
                  Container(width: 20, height: 2, color: isDarkMode ? Colors.white : Colors.black),
                  const SizedBox(height: 4),
                  Container(width: 20, height: 2, color: isDarkMode ? Colors.white : Colors.black),
                ],
              ),
              onSelected: (value) {
                if (value == 1) {
                  // Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfilePage()));
                } else if (value == 2) {
                  context.read<ThemeCubit>().toggleTheme();
                } else if (value == 3) {
                  // Change Language
                } else if (value == 4) {
                  // Logout
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem<int>(
                  value: 1,
                  child: Row(
                    children: const [
                      Icon(Icons.account_circle, size: 20),
                      SizedBox(width: 10),
                      Text("My Profile", style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.w400)),
                    ],
                  ),
                ),
                PopupMenuItem<int>(
                  value: 2,
                  child: Row(
                    children: [
                      Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode, size: 20),
                      const SizedBox(width: 10),
                      Text(isDarkMode ? "Light Mode" : "Dark Mode",
                          style: const TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.w400)),
                    ],
                  ),
                ),
                PopupMenuItem<int>(
                  value: 3,
                  child: Row(
                    children: const [
                      Icon(Icons.public, size: 20), // أيقونة كوكب/شبكة للغات
                      SizedBox(width: 10),
                      Text("Language", style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.w400)),
                    ],
                  ),
                ),
                PopupMenuItem<int>(
                  value: 4,
                  child: Row(
                    children: const [
                      Icon(Icons.logout, size: 20, color: Colors.red),
                      SizedBox(width: 10),
                      Text("Logout", style: TextStyle(color: Colors.red, fontFamily: 'Roboto', fontWeight: FontWeight.w400)),
                    ],
                  ),
                ),
              ],
            ),
          ] else ...[
            // Mobile menu button
            IconButton(
              onPressed: () => context.read<NavBarCubit>().toggleMenu(),
              icon: Icon(
                navState.isMenuOpen ? Icons.close : Icons.menu,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
            ),
          ],

          const SizedBox(width: 120),
        ],
      ),
    );
  }
}








/*
      CustomButton(
                    text: "Sign Up",
                    backgroundColor: Colors.white,
                    textColor: Colors.black,
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const SignUpPage()));
                    },
                  ),
                  CustomButton(
                    text: "Book an Appointment",
                    backgroundColor: Colors.orange,
                    textColor: Colors.white,
                    onPressed: () {
                      // Navigator.push(context, MaterialPageRoute(builder: (_) => const BookingPage()));
                    },
                  ),
 */