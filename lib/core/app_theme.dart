import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get base =>
      ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: AppColors.seed));
}
