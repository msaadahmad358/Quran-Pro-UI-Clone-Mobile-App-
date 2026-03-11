import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';

class AppThemeState {
  final ThemeMode mode;
  final Color primaryColor;

  AppThemeState({required this.mode, required this.primaryColor});

  AppThemeState copyWith({ThemeMode? mode, Color? primaryColor}) {
    return AppThemeState(
      mode: mode ?? this.mode,
      primaryColor: primaryColor ?? this.primaryColor,
    );
  }
}

final appThemeProvider = StateNotifierProvider<AppThemeNotifier, AppThemeState>(
  (ref) {
    return AppThemeNotifier();
  },
);

class AppThemeNotifier extends StateNotifier<AppThemeState> {
  AppThemeNotifier()
    : super(AppThemeState(mode: ThemeMode.system, primaryColor: Colors.pink));

  void setSystem() {
    state = state.copyWith(mode: ThemeMode.system);
  }

  void setLight() {
    state = state.copyWith(mode: ThemeMode.light);
  }

  void setDark() {
    state = state.copyWith(mode: ThemeMode.dark);
  }

  void changePrimaryColor(Color color) {
    state = state.copyWith(primaryColor: color);
  }
}
