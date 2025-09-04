class NavBarState {
  final bool isDarkMode;
  final bool isMenuOpen;

  NavBarState({required this.isDarkMode, required this.isMenuOpen});

  NavBarState copyWith({bool? isDarkMode, bool? isMenuOpen}) {
    return NavBarState(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      isMenuOpen: isMenuOpen ?? this.isMenuOpen,
    );
  }
}
