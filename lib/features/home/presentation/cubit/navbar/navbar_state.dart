class NavBarState {
  final bool isDarkMode;
  final bool isMenuOpen;
  final int selectedIndex;

  NavBarState({
    required this.isDarkMode,
    required this.isMenuOpen,
    this.selectedIndex = 0,
  });

  NavBarState copyWith({bool? isDarkMode, bool? isMenuOpen, int? selectedIndex}) {
    return NavBarState(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      isMenuOpen: isMenuOpen ?? this.isMenuOpen,
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }
}
