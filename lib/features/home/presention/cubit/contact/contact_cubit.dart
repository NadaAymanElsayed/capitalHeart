import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domian/entities/stat.dart';
import 'contact_state.dart';


class ContactCubit extends Cubit<ContactState> {
  ContactCubit() : super(ContactInitial());

  void loadStats() async {
    emit(ContactLoading());

    await Future.delayed(const Duration(milliseconds: 500));

    final stats = [
      Stat(
        title: "10K+",
        subtitle: "VISITORS",
        description: "Visitors welcomed, reflecting our community’s trust in our care.",
      ),
      Stat(
        title: "95%",
        subtitle: "HEALING SUCCESS",
        description: "Progressively maintain extensive infomediaries via extensible niches.",
      ),
      Stat(
        title: "500+",
        subtitle: "PATIENTS SERVED",
        description: "Proactively fabricate one-to-one materials via effective e-business.",
      ),
      Stat(
        title: "15+",
        subtitle: "CERTIFICATES & AWARDS",
        description: "Objectively innovate empowered manufactured products whereas parallel platforms.",
      ),
      Stat(
        title: "20+",
        subtitle: "YEARS OF EXPERIENCE",
        description: "Dynamically reinvent market-driven opportunities and ubiquitous interfaces.",
      ),
    ];

    emit(ContactLoaded(stats));
  }
}
