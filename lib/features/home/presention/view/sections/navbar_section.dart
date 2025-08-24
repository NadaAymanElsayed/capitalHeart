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
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(width: 40),
                      Image.asset(AppAssets.logo),
                    ],
                  ),
                  const Spacer(),
                  if (desktop) ...[
                    NavLink(text: 'Home', isDarkMode: isDarkMode),
                    NavLink(text: 'About us', isDarkMode: isDarkMode),
                    NavLink(text: 'Services', isDarkMode: isDarkMode),
                    IconButton(
                      onPressed: () => context.read<ThemeCubit>().toggleTheme(),
                      icon: Icon(
                        isDarkMode ? Icons.dark_mode : Icons.light_mode,
                        color: isDarkMode ? Colors.white : Colors.black,
                      ),
                    ),
                  ] else ...[
                    IconButton(
                      onPressed: () => context.read<NavBarCubit>().toggleMenu(),
                      icon: Icon(
                        navState.isMenuOpen ? Icons.close : Icons.menu,
                        color: Colors.white,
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




