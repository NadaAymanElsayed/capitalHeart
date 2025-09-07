import 'package:capital_heart/core/constant/colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/constant/assets/assets.dart';
import '../../../data/service_repo_impl.dart';
import '../../cubit/service/service_cubit.dart';
import '../../cubit/service/service_state.dart';
import '../../widgets/info_item.dart';
import '../../widgets/service.dart';

class ServiceSection extends StatelessWidget {
  const ServiceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ServiceCubit(ServiceRepositoryImpl())..fetchServices(),
      child: BlocBuilder<ServiceCubit, ServiceState>(
        builder: (context, state) {
          if (state is ServiceLoaded) {
            return Container(
              color: AppColors.liteBlack,
              child: Padding(
                padding: const EdgeInsets.only(left: 135, right: 125, bottom: 25, top: 70),
                child: SizedBox(
                  height: 600,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 4,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: List.generate(state.services.length, (index) {
                            final service = state.services[index];
                            return Flexible(
                              child: ServiceCard(
                                backgroundColor: service.backgroundColor,
                                image: service.image,
                                subtitle: service.subtitle,
                                title: service.title,
                                description: service.description,
                                isLastCard: index == state.services.length - 1,
                              ),
                            );
                          }),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 10.0),
                          child: Container(
                            height: 750,
                            color: AppColors.grayCard,
                            padding: const EdgeInsets.only(top: 15, bottom: 16 ),
                            child: InfoItemWidget(
                              imagePath: AppAssets.service5,
                              rows: state.infoItems,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}








