abstract class ThemeEvent {
  const ThemeEvent();
}

class ToggleTheme extends ThemeEvent {
  const ToggleTheme();
}

class LoadTheme extends ThemeEvent {
  const LoadTheme();
}

class SetDarkMode extends ThemeEvent {
  final bool isDarkMode;
  const SetDarkMode(this.isDarkMode);
}

