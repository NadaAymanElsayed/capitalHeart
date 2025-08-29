import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domian/repo/stat_repo.dart';
import '../../cubit/contact/contact_cubit.dart';
import '../../cubit/contact/contact_state.dart';
import '../../widgets/StatCard.dart';


class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color textColor = isDark ? Colors.white : Colors.black;
    const Color orangeColor = Colors.orange;

    return BlocProvider(
      create: (_) => ContactCubit(StatRepository())..loadStats(),
      child: BlocBuilder<ContactCubit, ContactState>(
        builder: (context, state) {
          if (state is ContactLoaded) {
            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "GREAT PRACTICE MEANS GREAT HEALTH CARE",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: isDark ? Colors.white : Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 15),
                  Container(
                    width: 60,
                    height: 2,
                    color: orangeColor,
                  ),
                  const SizedBox(height: 25),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "Capital Heart care ",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: orangeColor,
                          ),
                        ),
                        TextSpan(
                          text: "in numbers",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25),
                  Text(
                    "Dynamically target high-payoff intellectual capital for customized technologies. "
                        "Objectively integrate emerging core competencies.",
                    style: TextStyle(
                      fontSize: 14,
                      color: textColor.withOpacity(0.7),
                    ),
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: state.stats
                        .map((stat) => Expanded(
                      child: StatCard(
                        title: stat.title,
                        subtitle: stat.subtitle,
                        description: stat.description,
                      ),
                    ))
                        .toList(),
                  ),
                ],
              ),
            );
          }

          return const SizedBox(); // حالة الـ initial
        },
      ),
    );
  }
}

