import 'package:capital_heart/core/constant/colors/app_colors.dart';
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
            return Container(
              color: AppColors.liteBlack,
              height: 600,
              child: Padding(
                padding: const EdgeInsets.only(left: 140, right: 121),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 100,),
                    Text(
                      "GREAT PRACTICE MEANS GREAT HEALTH CARE",
                      style: TextStyle(
                        fontFamily: 'Roboto',
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        color: isDark ? Colors.white : Colors.grey[800],
                      ),
                    ),
                    const SizedBox(height: 15),
                    Container(
                      width: 60,
                      height: 2,
                      color: AppColors.orange,
                    ),
                    const SizedBox(height: 25),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "Capital Heart care ",
                            style: TextStyle(
                              fontFamily: 'Playfair',
                              fontSize: 60,
                              fontWeight: FontWeight.w800,
                              color: AppColors.orange,
                            ),
                          ),
                          TextSpan(
                            text: "in numbers",
                            style: TextStyle(
                              fontFamily: 'Playfair',
                              fontSize: 60,
                              fontWeight: FontWeight.w400,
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
                        fontWeight: FontWeight.w400,
                        fontSize: 20,
                        color: textColor.withOpacity(0.7),
                      ),
                    ),
                    const SizedBox(height: 32),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(state.stats.length * 2 - 1, (index) {
                        if (index.isEven) {
                          // الكروت نفسها
                          final stat = state.stats[index ~/ 2];
                          return Expanded(
                            child: StatCard(
                              title: stat.title,
                              subtitle: stat.subtitle,
                              description: stat.description,
                            ),
                          );
                        } else {
                          // الخط العمودي بين الكروت
                          return Row(
                            children: [
                              SizedBox(width: 5),
                              SizedBox(
                                width: 1, // عرض الخط
                                height: 150, // طول الخط، ممكن تزوديه حسب الكارت
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: AppColors.gray, // لون الخط
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                            ],
                          );
                        }
                      }),
                    ),

                  ],
                ),
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}

