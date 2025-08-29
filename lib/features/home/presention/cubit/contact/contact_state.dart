import '../../../domian/entities/stat.dart';

abstract class ContactState {}

class ContactInitial extends ContactState {}

class ContactLoaded extends ContactState {
  final List<Stat> stats;
  ContactLoaded(this.stats);
}

