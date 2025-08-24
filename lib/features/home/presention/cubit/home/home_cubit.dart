import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_state.dart';


class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  void toggleTheme() {
    emit(HomeThemeChanged());
  }

  void loadData() async {
    emit(HomeLoading());
    await Future.delayed(const Duration(seconds: 1)); // مثال
    emit(HomeLoaded());
  }
}
