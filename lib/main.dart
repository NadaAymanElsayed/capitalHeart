import 'package:flutter/material.dart';
import 'features/presentation/view/home_screen.dart';
import 'features/test.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Clinic Landing',
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFF8A00)),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF8A00),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: HomeScreen(
        onThemeChanged: () {
          setState(() {
            isDarkMode = !isDarkMode;
          });
        },
      ),
    );
  }
}


/// --- Responsive helpers ---
class Breakpoints {
  static const double desktop = 1100;
  static const double tablet = 800;
}

bool isDesktop(BuildContext context) => MediaQuery.of(context).size.width >= Breakpoints.desktop;
bool isTablet(BuildContext context) => MediaQuery.of(context).size.width >= Breakpoints.tablet && MediaQuery.of(context).size.width < Breakpoints.desktop;
bool isMobile(BuildContext context) => MediaQuery.of(context).size.width < Breakpoints.tablet;


