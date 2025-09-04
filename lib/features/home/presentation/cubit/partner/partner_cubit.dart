import 'package:bloc/bloc.dart';
import 'package:capital_heart/core/constant/assets/assets.dart';
import '../../../domian/entities/Partner.dart';


class PartnersCubit extends Cubit<List<Partner>> {
  PartnersCubit() : super([]) {
    loadPartners();
  }

  void loadPartners() {
    final partners = [
      Partner(imagePath: AppAssets.partnerSection1),
      Partner(imagePath: AppAssets.partnerSection2),
      Partner(imagePath: AppAssets.partnerSection3),
      Partner(imagePath: AppAssets.partnerSection4),
      Partner(imagePath: AppAssets.partnerSection5),
      Partner(imagePath: AppAssets.logo),
    ];

    emit(partners);
  }
}
