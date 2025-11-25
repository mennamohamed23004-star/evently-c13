import 'package:flutter/material.dart';

import 'color_manager.dart';

class AppStyle{
  static ThemeData lightTheme = ThemeData(
      scaffoldBackgroundColor: ColorManager.background,
      colorScheme: ColorScheme.light(
        primary: ColorManager.lightPrimary,
        secondary: ColorManager.lightSecondary,
        tertiary: ColorManager.lightTertiary,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        centerTitle: true,
      ),
    textTheme: TextTheme(
      titleMedium:TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: ColorManager.lightPrimary
      ),
      titleSmall: TextStyle(
        color: ColorManager.lightSecondary,
        fontWeight: FontWeight.w500,
        fontSize: 16
      ),
      labelLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color: Colors.white,
      )

    ),

  );
  static ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: ColorManager.backgroundDark,
    colorScheme: ColorScheme.dark(
      primary: ColorManager.darkPrimary,
      secondary: ColorManager.darkSecondary,
      tertiary: ColorManager.darkTertiary,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      centerTitle: true,
    ),
    textTheme: TextTheme(
      titleMedium:TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: ColorManager.darkPrimary
      ),
      titleSmall: TextStyle(
            color: ColorManager.darkSecondary,
            fontWeight: FontWeight.w500,
            fontSize: 16
        ),
        labelLarge: TextStyle(
          fontSize: 25,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        )
    ),
  );
}