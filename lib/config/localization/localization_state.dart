import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// State for LocalizationCubit.
///
/// `locale == null` means "use system locale".
class LocalizationState extends Equatable {
  final Locale? locale;

  const LocalizationState({required this.locale});

  factory LocalizationState.system() => const LocalizationState(locale: null);

  LocalizationState copyWith({Locale? locale}) {
    return LocalizationState(locale: locale);
  }

  @override
  List<Object?> get props => [locale?.languageCode];
}
