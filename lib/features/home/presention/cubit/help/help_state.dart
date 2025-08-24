part of 'help_cubit.dart';

abstract class HelpState {}

class HelpInitial extends HelpState {}

class HelpLoaded extends HelpState {
  final List<HelpService> services;
  HelpLoaded(this.services);
}


// ---- Cubit ----




//
// abstract class HelpState {}
//
// class HelpInitial extends HelpState {}
//
// class HelpDoctorSelected extends HelpState {}

