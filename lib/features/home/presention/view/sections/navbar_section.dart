import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/constant/assets/assets.dart';
import '../../../../../main.dart';
import '../../cubit/navbar/navbar_cubit.dart';
import '../../cubit/navbar/navbar_state.dart';
import '../../cubit/theme/theme_cubit.dart';
import '../../cubit/theme/theme_state.dart';
import '../../widgets/navbar.dart';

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
              color: Theme.of(context).scaffoldBackgroundColor.withOpacity(0.25),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Row(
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
                    NavLink(text: 'Home', isDarkMode: isDarkMode),
                    NavLink(text: 'About us', isDarkMode: isDarkMode),
                    NavLink(text: 'Services', isDarkMode: isDarkMode),
                    NavLink(text: 'Overview', isDarkMode: isDarkMode),
                    NavLink(text: 'News', isDarkMode: isDarkMode),
                    NavLink(text: 'Portfolio', isDarkMode: isDarkMode),
                    NavLink(text: 'Contact Us', isDarkMode: isDarkMode),
                    const SizedBox(width: 20),

                    // Sign Up Button
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        side: const BorderSide(color: Colors.black12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 12),
                      ),
                      child: const Text("Sign Up"),
                    ),
                    const SizedBox(width: 10),

                    // Book Appointment Button
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 12),
                      ),
                      child: const Text(
                        "Book an Appointment",
                        style: TextStyle(color: Colors.white),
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
                          // My Profile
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
                          child: Text("My Profile"),
                        ),
                        PopupMenuItem<int>(
                          value: 2,
                          child: Text(isDarkMode ? "Light Mode" : "Dark Mode"),
                        ),
                        const PopupMenuItem<int>(
                          value: 3,
                          child: Text("Language"),
                        ),
                        const PopupMenuItem<int>(
                          value: 4,
                          child: Text(
                            "Logout",
                            style: TextStyle(color: Colors.red),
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
                        color: isDarkMode ? Colors.white : Colors.black, // <--- هنا التعديل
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





