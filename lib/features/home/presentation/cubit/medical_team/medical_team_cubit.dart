import 'package:capital_heart/core/constant/assets/assets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domian/entities/MedicalDoctor.dart';
part 'medical_team_state.dart';

class MedicalTeamCubit extends Cubit<List<MedicalDoctor>> {
  MedicalTeamCubit()
      : super([
    MedicalDoctor(imagePath: AppAssets.medicalTeam1),
    MedicalDoctor(imagePath: AppAssets.medicalTeam2),
    MedicalDoctor(imagePath: AppAssets.medicalTeam3),
    MedicalDoctor(imagePath: AppAssets.medicalTeam4),
  ]);
}

