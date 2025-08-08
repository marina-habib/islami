import 'package:flutter/material.dart';
import 'package:islamy/uitils/app_colors.dart';

class AppTheme {
  static final ThemeData darkmode = ThemeData(
    scaffoldBackgroundColor: AppColors.transparent,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: AppColors.white,
      unselectedItemColor: AppColors.black,
    ),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: AppColors.black,
      iconTheme: IconThemeData(color: AppColors.gold),
    ),
  );
}
