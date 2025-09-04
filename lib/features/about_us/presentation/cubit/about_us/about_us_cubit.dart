import 'package:flutter_bloc/flutter_bloc.dart';
import 'about_us_state.dart';

class AboutUsCubit extends Cubit<AboutUsState> {
  AboutUsCubit() : super(AboutUsInitial());

  void startLoading() => emit(AboutUsLoading());
  void finishLoading() => emit(AboutUsLoaded());
  void throwError(String msg) => emit(AboutUsError(msg));
}
