import 'package:capital_heart/features/home/presention/view/sections/contact_section.dart';
import 'package:capital_heart/features/home/presention/view/sections/doctors_section.dart';
import 'package:capital_heart/features/home/presention/view/sections/footer_section.dart';
import 'package:capital_heart/features/home/presention/view/sections/help_section.dart';
import 'package:capital_heart/features/home/presention/view/sections/hero_section.dart';
import 'package:capital_heart/features/home/presention/view/sections/blog_section.dart';
import 'package:capital_heart/features/home/presention/view/sections/location_section/location_section.dart';
import 'package:capital_heart/features/home/presention/view/sections/medical_team_section.dart';
import 'package:capital_heart/features/home/presention/view/sections/navbar_section.dart';
import 'package:capital_heart/features/home/presention/view/sections/partners_section.dart';
import 'package:capital_heart/features/home/presention/view/sections/service.dart';
import 'package:capital_heart/features/home/presention/view/sections/subscribe_section.dart';
import 'package:capital_heart/features/home/presention/view/sections/testimonials_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/navbar/navbar_cubit.dart';
import 'sections/about_section.dart';
import '../cubit/home/home_cubit.dart';
import '../cubit/home/home_state.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          body: Stack(
            children: [
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.only(top: 60),
                  child: ListView(
                    children: [
                      const AboutSection(),
                      const HeroSection(),
                      const ServiceSection(),
                      const DoctorsSection(),
                      const SizedBox(height: 300),
                      const HelpSection(),
                      const TestimonialsSection(),
                      const BlogSection(),
                      const ContactSection(),
                      const SubscribeSection(),
                      const MedicalTeamSection(),
                      const PartnersSection(),
                      LocationSection(
                        key: ValueKey('location_section'),),
                      FooterSection(),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: BlocProvider(
                  create: (_) => NavBarCubit(),
                  child: const TopNavBar(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

