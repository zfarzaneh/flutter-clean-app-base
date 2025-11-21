part of "theme_cubit.dart";

class ThemeState extends Equatable {
  final ThemeMode themeMode;
  final double fontScale;

  const ThemeState({
    required this.themeMode,
    required this.fontScale,
  });

  ThemeState copyWith({
    ThemeMode? themeMode,
    double? fontScale,
  }) {
    return ThemeState(
      themeMode: themeMode ?? this.themeMode,
      fontScale: fontScale ?? this.fontScale,
    );
  }

  @override
  List<Object> get props => [themeMode, fontScale];
}
