import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domian/entities/stat.dart';
import '../../../domian/repo/stat_repo.dart';
import 'contact_state.dart';


class ContactCubit extends Cubit<ContactState> {
  final StatRepository repository;
  ContactCubit(this.repository) : super(ContactInitial());

  void loadStats() {
    final stats = repository.getStats();
    emit(ContactLoaded(stats));
  }
}
