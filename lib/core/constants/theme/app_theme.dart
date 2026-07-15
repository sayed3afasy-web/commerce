import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    listTileTheme: const ListTileThemeData(
      textColor: Color.fromARGB(255, 251, 253, 253),
      iconColor: Colors.deepPurpleAccent,
      tileColor: AppColors.lisTileLight,
      titleTextStyle: TextStyle(
        fontWeight: FontWeight.bold,
        fontFamily: 'Tajawal',
      ),
      subtitleTextStyle: TextStyle(fontFamily: 'Lateef', fontSize: 25),
    ),
    cardTheme: CardThemeData(
      color: AppColors.cardLight,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    brightness: Brightness.light,
    primaryColor: AppColors.primaryLight,
    scaffoldBackgroundColor: AppColors.scaffoldLight,
    colorScheme: ColorScheme.light(
      primary: AppColors.primaryLight,
      secondary: Colors.deepPurpleAccent,
    ),
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      backgroundColor: AppColors.appBarLight,
      foregroundColor: Colors.white,
      elevation: 0,
      titleTextStyle: TextStyle(
        fontFamily: 'Lateef',
        fontSize: 30,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: TextTheme(
      bodyMedium: TextStyle(color: Color.fromARGB(255, 15, 15, 15)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      hintStyle: TextStyle(color: Colors.black, fontSize: 25),
      labelStyle: TextStyle(color: Colors.black, fontSize: 20),
      contentPadding: EdgeInsets.only(top: 21, bottom: 20),
      fillColor: Color.fromARGB(255, 228, 228, 221),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(22),
        borderSide: BorderSide(width: 10),
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    listTileTheme: const ListTileThemeData(
      textColor: Color.fromARGB(255, 251, 253, 253),
      iconColor: Colors.deepPurpleAccent,
      tileColor: AppColors.lisTileDark,
      titleTextStyle: TextStyle(
        fontWeight: FontWeight.bold,
        fontFamily: 'Tajawal',
      ),
      subtitleTextStyle: TextStyle(fontFamily: 'Lateef', fontSize: 25),
    ),
    cardTheme: CardThemeData(
      color: AppColors.cardDark,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    brightness: Brightness.dark,
    primaryColor: AppColors.primaryDark,
    scaffoldBackgroundColor: AppColors.scaffoldDark,
    colorScheme: ColorScheme.dark(
      primary: AppColors.primaryDark,
      secondary: Colors.deepPurpleAccent,
    ),
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      backgroundColor: AppColors.appBarDark,
      foregroundColor: Colors.white,
      elevation: 0,
      titleTextStyle: TextStyle(
        fontFamily: 'Lateef',
        fontSize: 30,
        fontWeight: FontWeight.bold,
      ),
    ),
    textTheme: TextTheme(
      bodyMedium: TextStyle(color: Color.fromARGB(255, 240, 245, 245)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      hintStyle: TextStyle(
        color: const Color.fromARGB(255, 230, 226, 226),
        fontSize: 25,
      ),
      labelStyle: TextStyle(
        color: const Color.fromARGB(255, 224, 220, 220),
        fontSize: 20,
      ),
      contentPadding: EdgeInsets.only(top: 21, bottom: 20),
      fillColor: Color.fromARGB(255, 27, 27, 27),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(22),
        borderSide: BorderSide(width: 10),
      ),
    ),
  );
}
