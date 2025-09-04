import 'package:capital_heart/features/about_us/presentation/view/about_us.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/constant/assets/assets.dart';
import '../../../../../main.dart';
import '../../../../sign_up/sign_up.dart';
import '../../cubit/navbar/navbar_cubit.dart';
import '../../cubit/navbar/navbar_state.dart';
import '../../cubit/theme/theme_cubit.dart';
import '../../cubit/theme/theme_state.dart';
import '../../widgets/navbar.dart';
import '../home.dart';


class TopNavBar extends StatelessWidget {
  const TopNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final bool desktop = isDesktop(context);

    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, themeState) {
        final bool isDarkMode = themeState.isDarkMode;

        return BlocBuilder<NavBarCubit, NavBarState>(
          builder: (context, navState) {
            return Container(
              width: 1910,
              height: 87,
              color: isDarkMode ? Colors.black : Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // Logo
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(width: 20),
                      Image.asset(
                        AppAssets.logo,
                        height: 40,
                      ),
                    ],
                  ),

                  const Spacer(),

                  if (desktop) ...[
                    NavLink(
                      text: 'Home',
                      isDarkMode: isDarkMode,
                      onTap: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (_) => const HomeScreen()));
                      },
                    ),
                    NavLink(
                      text: 'About us',
                      isDarkMode: isDarkMode,
                      onTap: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (_) => const AboutUs()));
                      },
                    ),
                    NavLink(
                      text: 'Services',
                      isDarkMode: isDarkMode,
                      onTap: () {
                        // Navigator.push(context,
                        //     MaterialPageRoute(builder: (_) => const ServicesPage()));
                      },
                    ),
                    NavLink(
                      text: 'Overview',
                      isDarkMode: isDarkMode,
                      onTap: () {
                        // Navigator.push(context,
                        //     MaterialPageRoute(builder: (_) => const OverviewPage()));
                      },
                    ),
                    NavLink(
                      text: 'News',
                      isDarkMode: isDarkMode,
                      onTap: () {
                        // Navigator.push(context,
                        //     MaterialPageRoute(builder: (_) => const NewsPage()));
                      },
                    ),
                    NavLink(
                      text: 'Portfolio',
                      isDarkMode: isDarkMode,
                      onTap: () {
                        // Navigator.push(context,
                        //     MaterialPageRoute(builder: (_) => const PortfolioPage()));
                      },
                    ),
                    NavLink(
                      text: 'Contact Us',
                      isDarkMode: isDarkMode,
                      onTap: () {
                        // Navigator.push(context,
                        //     MaterialPageRoute(builder: (_) => const ContactPage()));
                      },
                    ),
                    const SizedBox(width: 20),

                    // Sign Up Button
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (_) => const SignUpPage()));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        side: const BorderSide(color: Colors.black12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding:
                        const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                      ),
                      child: const Text("Sign Up",
                      style: TextStyle(
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.bold,
                      ),),
                    ),
                    const SizedBox(width: 10),

                    // Book Appointment Button
                    ElevatedButton(
                      onPressed: () {
                        // Navigator.push(context,
                        //     MaterialPageRoute(builder: (_) => const BookAppointmentPage()));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding:
                        const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                      ),
                      child: const Text(
                        "Book an Appointment",
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: 'Roboto',
                          fontWeight: FontWeight.bold,),
                      ),
                    ),
                    const SizedBox(width: 10),

                   // Popup Menu (My Profile, Theme, Language, Logout)
                    PopupMenuButton<int>(
                      icon: Icon(
                        Icons.menu,
                        color: isDarkMode ? Colors.white : Colors.black,
                      ),
                      onSelected: (value) {
                        if (value == 1) {
                          // Navigator.push(context,
                          //     MaterialPageRoute(builder: (_) => const ProfilePage()));
                        } else if (value == 2) {
                          context.read<ThemeCubit>().toggleTheme();
                        } else if (value == 3) {
                          // Change Language
                        } else if (value == 4) {
                          // Logout
                        }
                      },
                      itemBuilder: (context) => [
                        const PopupMenuItem<int>(
                          value: 1,
                          child: Text("My Profile",
                          style: TextStyle(
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.w400,
                          ),),
                        ),
                        PopupMenuItem<int>(
                          value: 2,
                          child: Text(isDarkMode ? "Light Mode" : "Dark Mode",
                            style: TextStyle(
                              fontFamily: 'Roboto',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        const PopupMenuItem<int>(
                          value: 3,
                          child: Text("Language",
                            style: TextStyle(
                              fontFamily: 'Roboto',
                              fontWeight: FontWeight.w400,
                            ),),
                        ),
                        const PopupMenuItem<int>(
                          value: 4,
                          child: Text(
                            "Logout",
                            style: TextStyle(color: Colors.red,
                              fontFamily: 'Roboto',
                              fontWeight: FontWeight.w400,
                            ),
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
                ],
              ),
            );
          },
        );
      },
    );
  }
}






