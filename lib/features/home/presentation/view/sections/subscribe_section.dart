import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/constant/assets/assets.dart';
import '../../../../../core/constant/colors/app_colors.dart';
import '../../../../../widgets/custom_button.dart';
import '../../../domian/entities/subscribe_item.dart';
import '../../cubit/subscribe/subscribe_cubit.dart';
import '../../cubit/subscribe/subscribe_state.dart';

class SubscribeSection extends StatelessWidget {
  const SubscribeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SubscribeCubit()..loadSubscribeData(),
      child: BlocBuilder<SubscribeCubit, SubscribeState>(
        builder: (context, state) {
          final bool isDark = Theme.of(context).brightness == Brightness.dark;
          final Color textColor = isDark ? Colors.white : Colors.black;
          const Color orangeColor = Colors.orange;

          SubscribeItem? item;
          if (state is SubscribeLoaded) {
            item = state.subscribeItem;
          }

          return SizedBox(
            height: 700,
            width: double.infinity,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    isDark ? AppAssets.subDark : AppAssets.subLight,
                    fit: BoxFit.contain,
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withOpacity(0.16),
                          Colors.black.withOpacity(0.2),
                          Colors.transparent,
                        ],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 125),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 5,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                item?.title ?? "",
                                style: TextStyle(
                                  fontFamily: 'Roboto',
                                  fontSize: 24,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.gray,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Container(
                                width: 60,
                                height: 2,
                                color: AppColors.orange,
                              ),
                              const SizedBox(height: 12),
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "We have some \n",
                                      style: TextStyle(
                                        fontFamily: 'Playfair',
                                        fontSize: 65,
                                        fontWeight: FontWeight.w400,
                                        color: textColor,
                                      ),
                                    ),
                                    TextSpan(
                                      text: "Good news",
                                      style: TextStyle(
                                        fontFamily: 'Playfair',
                                        fontSize: 65,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.orange,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 20),
                              Text(item?.description ?? "", style: TextStyle(
                                fontFamily: 'Roboto',
                                fontSize: 19,
                                fontWeight: FontWeight.w400,
                              ),),
                              const SizedBox(height: 20),
                              Row(
                                children: [
                                  SizedBox(
                                    width: 375,
                                    height: 43,
                                    child: TextField(
                                      decoration: InputDecoration(
                                        hintText: "Type in your email address",
                                        hintStyle: TextStyle(
                                          fontFamily: 'Roboto',
                                          fontWeight: FontWeight.w300,
                                          fontSize: 14,
                                          color: AppColors.liteBlack,
                                        ),
                                        filled: true,
                                        fillColor: Colors.white,
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(30),
                                          borderSide: BorderSide.none,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  SizedBox(
                                    width: 127,
                                    height: 43,
                                    child:   CustomButton(
                                      text: "Subscribe",
                                      backgroundColor: orangeColor,
                                      textColor: textColor,
                                      fontSize: 13,
                                      fontFamily: 'Roboto',
                                      fontWeight: FontWeight.w700,
                                      onPressed: () {},
                                    ),
                                    // ElevatedButton(
                                    //   onPressed: () {},
                                    //   style: ElevatedButton.styleFrom(
                                    //     backgroundColor: orangeColor,
                                    //     padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                                    //     shape: RoundedRectangleBorder(
                                    //       borderRadius: BorderRadius.circular(30),
                                    //     ),
                                    //   ),
                                    //   child: Text(
                                    //     "Subscribe",
                                    //     style: TextStyle(color: textColor,
                                    //     fontWeight: FontWeight.w700,
                                    //     fontFamily: 'Roboto',
                                    //     fontSize: 13),
                                    //   ),
                                    // ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const Spacer(flex: 3),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}