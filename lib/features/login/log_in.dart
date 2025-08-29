import 'package:capital_heart/core/constant/assets/assets.dart';
import 'package:capital_heart/core/constant/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../home/presention/cubit/theme/theme_cubit.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = context.watch<ThemeCubit>().state.isDarkMode;
    return Scaffold(
      body: Row(
        children: [

          Expanded(
            flex: 1,
            child: Container(
              color: AppColors.orange,
              child: Stack(
                children: [
                  Positioned.fill(
                    bottom: 250,
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Image.asset(
                        height: 400,
                        width: double.infinity,
                        AppAssets.login,
                        fit: BoxFit.cover,
                        color: Colors.white.withOpacity(0.9),
                        colorBlendMode: BlendMode.modulate,
                      ),
                    ),
                  ),
                  SizedBox(height: 200,),
                  Positioned.fill(
                    bottom: 200,
                    child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Image.asset(AppAssets.logo2)),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      color: AppColors.darkOrange,
                      padding: const EdgeInsets.all( 50.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Welcome to Capital Heart Clinic",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Registration, appointments, medical records, and\n"
                                "cardiac tests — all in one secure, easy-to-use platform.",
                            style: TextStyle(
                              fontSize: 16,
                                color: isDarkMode ? Colors.white : Colors.black
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ---------- Right Side ----------
          Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 60),
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Align(
                        alignment: Alignment.topLeft,
                        child: Image.asset(AppAssets.loginLogo,
                        ),
                      ),
                      const Text(
                        "Login",
                        style: TextStyle(
                          fontSize: 28,
                          fontFamily: 'Roboto',
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.left,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        "Enter your credentials to login your account",
                        style: TextStyle(color: Colors.white70,
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.w400),
                      ),
                      const SizedBox(height: 30),

                      // Username
                      const TextField(
                        decoration: InputDecoration(
                          hintText: "User name",
                          filled: true,
                          fillColor: Colors.white10,
                          hintStyle: TextStyle(
                            fontFamily: 'Roboto',
                              fontWeight: FontWeight.w400
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(16)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Password
                      const TextField(
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: "Password",
                          hintStyle: TextStyle(
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.w400
                          ),
                          filled: true,
                          fillColor: Colors.white10,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(16)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {},
                          child:  Text("Forgot password?",
                            style: TextStyle(
                              color: AppColors.orange,
                              fontFamily: 'Roboto',
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Login Button
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                        ),
                        child: const Text(
                          "Login",
                          style: TextStyle(
                            fontSize: 20,
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Google Button
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16)),
                          side: const BorderSide(color: Colors.white),
                          foregroundColor: Colors.white,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(AppAssets.iconG),
                            SizedBox(width: 15,),
                            const Text("Login with Google",
                            style: TextStyle(
                              fontSize: 20,
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.w600
                            ),),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Sign Up
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Don’t have an account?",
                            style: TextStyle(color: Colors.white70,
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.w400,
                                fontSize: 23),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text("Sign Up",
                            style: TextStyle(
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.w400,
                                fontSize: 23
                            ),),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
