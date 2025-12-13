import 'package:dream_journey/resources/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppThemes {
  static final ThemeData defaultTheme = ThemeData(
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.kTransparentColor,
    ),
    scaffoldBackgroundColor: AppColors.kBackgroundColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.kTransparentColor,
      surfaceTintColor: AppColors.kTransparentColor,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: AppColors.kTransparentColor,
        statusBarIconBrightness: Brightness.dark, // Android
        statusBarBrightness: Brightness.light, // iOS
      ),
    ),
  );

  static void setSystemUIOverlayStyle() {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: AppColors.kTransparentColor,
      statusBarIconBrightness: Brightness.dark, // Android
      statusBarBrightness: Brightness.light, // iOS
    ));
  }
}
