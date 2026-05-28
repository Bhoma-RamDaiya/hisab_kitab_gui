import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

abstract class ThemeEvent extends Equatable {
  const ThemeEvent();

  @override
  List<Object?> get props => [];
}

class LoadThemeEvent extends ThemeEvent {}

class ToggleThemeEvent extends ThemeEvent {}

class ThemeBloc extends Bloc<ThemeEvent, ThemeMode> {
  static const String _themeKey = 'app_theme_mode';
  final FlutterSecureStorage _storage;

  ThemeBloc({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage(),
        super(ThemeMode.light) {
    on<LoadThemeEvent>(_onLoadTheme);
    on<ToggleThemeEvent>(_onToggleTheme);
    
    // Proactively load saved configurations on initialization
    add(LoadThemeEvent());
  }

  Future<void> _onLoadTheme(LoadThemeEvent event, Emitter<ThemeMode> emit) async {
    try {
      final savedTheme = await _storage.read(key: _themeKey);
      if (savedTheme != null) {
        if (savedTheme == 'dark') {
          emit(ThemeMode.dark);
        } else if (savedTheme == 'light') {
          emit(ThemeMode.light);
        } else {
          emit(ThemeMode.system);
        }
      } else {
        emit(ThemeMode.light);
      }
    } catch (_) {
      emit(ThemeMode.light);
    }
  }

  Future<void> _onToggleTheme(ToggleThemeEvent event, Emitter<ThemeMode> emit) async {
    final nextMode = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    emit(nextMode);
    try {
      await _storage.write(
        key: _themeKey,
        value: nextMode == ThemeMode.dark ? 'dark' : 'light',
      );
    } catch (_) {
      // Gracefully swallow secure storage write exceptions in sandboxed test runs
    }
  }
}
