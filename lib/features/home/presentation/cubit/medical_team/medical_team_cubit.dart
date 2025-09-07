import 'package:capital_heart/core/constant/assets/assets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domian/entities/MedicalDoctor.dart';


class MedicalTeamCubit extends Cubit<MedicalTeamState> {
  final List<MedicalDoctor> allDoctors = [
    MedicalDoctor(imagePath: AppAssets.medicalTeam1),
    MedicalDoctor(imagePath: AppAssets.medicalTeam2),
    MedicalDoctor(imagePath: AppAssets.medicalTeam3),
    MedicalDoctor(imagePath: AppAssets.medicalTeam4),
    MedicalDoctor(imagePath: AppAssets.medicalTeam1),
    MedicalDoctor(imagePath: AppAssets.medicalTeam2),
    MedicalDoctor(imagePath: AppAssets.medicalTeam3),
    MedicalDoctor(imagePath: AppAssets.medicalTeam4),
  ];

  bool showAll = false; // هل نعرض كل الصور؟

  MedicalTeamCubit() : super(MedicalTeamInitial());

  List<MedicalDoctor> get displayedDoctors =>
      showAll ? allDoctors : allDoctors.take(4).toList();

  void toggleShow() {
    showAll = !showAll;
    emit(MedicalTeamUpdated(displayedDoctors, showAll));
  }
}

// States
abstract class MedicalTeamState {}

class MedicalTeamInitial extends MedicalTeamState {}

class MedicalTeamUpdated extends MedicalTeamState {
  final List<MedicalDoctor> doctors;
  final bool showAll;

  MedicalTeamUpdated(this.doctors, this.showAll);
}



