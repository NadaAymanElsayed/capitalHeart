import 'package:flutter_bloc/flutter_bloc.dart';
import 'navbar_state.dart';

class NavBarCubit extends Cubit<NavBarState> {
  NavBarCubit() : super(NavBarState(isDarkMode: false, isMenuOpen: false));

  void toggleMenu() => emit(state.copyWith(isMenuOpen: !state.isMenuOpen));
  void setSelectedIndex(int index) => emit(state.copyWith(selectedIndex: index));
}
