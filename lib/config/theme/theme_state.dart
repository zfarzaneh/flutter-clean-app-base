part of "theme_cubit.dart";


/// State for ThemeCubit.
///
/// It holds both the current ThemeMode and the global fontScale used
/// by the application.
class ThemeState extends Equatable {
  final ThemeMode themeMode;
  final double fontScale;

  const ThemeState({
    required this.themeMode,
    required this.fontScale,
  });

  factory ThemeState.initial() {
    return const ThemeState(
      themeMode: ThemeMode.system,
      fontScale: 1.0,
    );
  }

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
