import 'package:capital_heart/features/home/presentation/cubit/theme/theme_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(ThemeState(true)); // Dark Mode افتراضي

  void toggleTheme() => emit(ThemeState(!state.isDarkMode));

  void setDarkMode(bool value) => emit(ThemeState(value));
}

