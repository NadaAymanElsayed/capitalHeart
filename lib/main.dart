import 'package:capital_heart/core/constant/colors/app_colors.dart';
import 'package:capital_heart/widgets/indexed_stack.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'features/about_us/presentation/cubit/about_us/about_us_cubit.dart';
import 'features/home/data/doctor_repository_impl.dart';
import 'features/home/data/service_repo_impl.dart';
import 'features/home/domian/repo/stat_repo.dart';
import 'features/home/presentation/cubit/Hero/hero_cubit.dart';
import 'features/home/presentation/cubit/blog/blog_cubit.dart';
import 'features/home/presentation/cubit/contact/contact_cubit.dart';
import 'features/home/presentation/cubit/doctors/doctors_cubit.dart';
import 'features/home/presentation/cubit/help/help_cubit.dart';
import 'features/home/presentation/cubit/home/home_cubit.dart';
import 'features/home/presentation/cubit/medical_team/medical_team_cubit.dart';
import 'features/home/presentation/cubit/navbar/navbar_cubit.dart';
import 'features/home/presentation/cubit/partner/partner_cubit.dart';
import 'features/home/presentation/cubit/service/service_cubit.dart';
import 'features/home/presentation/cubit/subscribe/subscribe_cubit.dart';
import 'features/home/presentation/cubit/testimonial/testimonial_cubit.dart';
import 'features/home/presentation/cubit/theme/theme_cubit.dart';
import 'features/home/presentation/cubit/theme/theme_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'firebase_options.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    ScreenUtilInit(
      designSize: const Size(1440, 1024),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => AboutUsCubit()),
            BlocProvider(create: (_) => HomeCubit()),
            BlocProvider(create: (_) => DoctorCubit(DoctorRepositoryImpl())..fetchDoctors()),
            BlocProvider(create: (_) => BlogCubit()),
            BlocProvider(create: (_) => ContactCubit(StatRepository())..loadStats()),
            BlocProvider(create: (_) => HelpCubit()),
            BlocProvider(create: (_) => HeroCubit()),
            BlocProvider(create: (_) => MedicalTeamCubit()),
            BlocProvider(create: (_) => PartnersCubit()),
            BlocProvider(create: (_) => NavBarCubit()),
            BlocProvider(create: (_) => ServiceCubit(ServiceRepositoryImpl())..fetchServices()),
            BlocProvider(create: (_) => SubscribeCubit()),
            BlocProvider(create: (_) => TestimonialCubit()),
            BlocProvider(create: (_) => ThemeCubit()..setDarkMode(true)),
          ],
          child: const MyApp(),
        );
      },
    ),
  );
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Clinic Landing',
          theme: ThemeData(
            brightness: Brightness.light,
            colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFF8A00)),
            useMaterial3: true,
            scaffoldBackgroundColor: Colors.white, // لون الخلفية في Light Mode
          ),
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFFFF8A00),
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
            scaffoldBackgroundColor: AppColors.black, // لون الخلفية في Dark Mode
          ),
          themeMode: state.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          home: MainScreen(),
        );
      },
    );
  }
}




/// --- Responsive helpers ---
class Breakpoints {
  static const double desktop = 1100;
  static const double tablet = 800;
}

bool isDesktop(BuildContext context) => MediaQuery.of(context).size.width >= Breakpoints.desktop;
bool isTablet(BuildContext context) =>
    MediaQuery.of(context).size.width >= Breakpoints.tablet && MediaQuery.of(context).size.width < Breakpoints.desktop;
bool isMobile(BuildContext context) => MediaQuery.of(context).size.width < Breakpoints.tablet;



