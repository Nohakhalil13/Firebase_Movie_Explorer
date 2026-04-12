import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.dark) {
    getTheme(); // Load saved theme on start
  }

  void toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    if (state == ThemeMode.dark) {
      emit(ThemeMode.light);
      await prefs.setBool('isDark', false);
    } else {
      emit(ThemeMode.dark);
      await prefs.setBool('isDark', true);
    }
  }

  void getTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool('isDark') ?? true;
    emit(isDark ? ThemeMode.dark : ThemeMode.light);
  }
}