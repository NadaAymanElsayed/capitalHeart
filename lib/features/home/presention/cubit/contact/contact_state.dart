import '../../../domian/entities/stat.dart';

abstract class ContactState {}

class ContactInitial extends ContactState {}

class ContactLoading extends ContactState {}

class ContactLoaded extends ContactState {
  final List<Stat> stats;
  ContactLoaded(this.stats);
}

class ContactError extends ContactState {
  final String message;
  ContactError(this.message);
}

