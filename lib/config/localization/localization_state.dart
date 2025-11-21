import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// State object for localization feature.
class LocalizationState extends Equatable {
  final Locale locale;

  const LocalizationState({required this.locale});

  LocalizationState copyWith({Locale? locale}) {
    return LocalizationState(
      locale: locale ?? this.locale,
    );
  }

  @override
  List<Object> get props => <Object>[locale];
}
