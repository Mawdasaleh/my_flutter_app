import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/constant/color.dart';

ThemeData themeEnglish = ThemeData(
  fontFamily: "EpundaSlab",
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: AppColor.primaryColor,
  ),

  appBarTheme: AppBarTheme(
    color: AppColor.primaryColor,
    centerTitle: true,
    elevation: 0,
    iconTheme: IconThemeData(color: AppColor.primaryColor),
    titleTextStyle: const TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontFamily: "EpundaSlab",
      fontSize: 25,
    ),
  ),
  textTheme: TextTheme(
    headlineLarge: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 22,
      color: AppColor.color5,
    ),

    headlineMedium: TextStyle(fontSize: 26, color: AppColor.color5),

    headlineSmall: TextStyle(fontSize: 16, color: AppColor.color5),
    bodyLarge: TextStyle(
      height: 2,
      color: AppColor.color1,
      fontWeight: FontWeight.bold,

      fontSize: 14,
    ),

    bodySmall: TextStyle(height: 2, color: AppColor.color5, fontSize: 16),
  ),
  primarySwatch: Colors.blue,
);

ThemeData themeArabic = ThemeData(
  fontFamily: "Cairo",
  textTheme: const TextTheme(
    headlineLarge: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 22,
      color: AppColor.color1,
    ),
    bodyLarge: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 26,
      color: AppColor.color1,
    ),
    bodyMedium: TextStyle(
      height: 2,
      color: AppColor.color1,
      fontWeight: FontWeight.bold,
      fontSize: 14,
    ),

    bodySmall: TextStyle(height: 2, color: AppColor.color1, fontSize: 14),
  ),
  primarySwatch: Colors.blue,
);
