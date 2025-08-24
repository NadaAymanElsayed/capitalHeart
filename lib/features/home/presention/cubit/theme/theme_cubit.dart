import 'package:capital_heart/features/home/presention/cubit/theme/theme_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(ThemeState(false));

  void toggleTheme() => emit(ThemeState(!state.isDarkMode));
}
