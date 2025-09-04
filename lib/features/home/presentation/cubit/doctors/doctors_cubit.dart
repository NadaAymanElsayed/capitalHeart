import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/doctor_repository_impl.dart';
import 'doctors_state.dart';


class DoctorCubit extends Cubit<DoctorState> {
  final DoctorRepositoryImpl repository;

  DoctorCubit(this.repository) : super(DoctorInitial());

  void fetchDoctors() {
    emit(DoctorLoading());
    try {
      final doctors = repository.getDoctors();
      emit(DoctorLoaded(doctors));
    } catch (e) {
      emit(DoctorError("Failed to load doctors"));
    }
  }
}





