import 'package:evently/Utilis/app_color.dart';
import 'package:evently/Utilis/app_style.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightMode = ThemeData(
    primaryColor: AppColor.primaryLightColor,
    focusColor: AppColor.whiteColor,
    highlightColor: AppColor.grayColor,
    scaffoldBackgroundColor: AppColor.whiteColor,
    secondaryHeaderColor: AppColor.blackColor,

    textTheme: TextTheme(

      headlineLarge: AppStyle.bold20black,
      bodyMedium: AppStyle.bold16primary,
      labelSmall: AppStyle.bold14black,
      labelMedium: AppStyle.bold16black,
      displayMedium: AppStyle.bold16gray,
displaySmall: AppStyle.bold16white,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColor.whiteColor,
    ),
    bottomAppBarTheme: BottomAppBarThemeData(color: AppColor.primaryLightColor),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColor.whiteColor,
      unselectedItemColor: AppColor.whiteColor,
      selectedLabelStyle: AppStyle.bold12white,
      unselectedLabelStyle: AppStyle.bold12white,
      backgroundColor: AppColor.transparentColor,
      elevation: 0,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColor.primaryLightColor,
      foregroundColor: AppColor.whiteColor,
    ),
  );

  static ThemeData darkMode = ThemeData(
    primaryColor: AppColor.primaryDarkColor,
    focusColor: AppColor.primaryLightColor,
    highlightColor: AppColor.primaryLightColor,
    scaffoldBackgroundColor: AppColor.primaryDarkColor,
    secondaryHeaderColor: AppColor.whiteColor,

    textTheme: TextTheme(
      headlineLarge: AppStyle.bold20white,
      bodyMedium: AppStyle.bold16white,
      labelSmall: AppStyle.bold14white,
      labelMedium: AppStyle.bold16white,
      displaySmall: AppStyle.bold16black,

      displayMedium: AppStyle.bold16white,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColor.primaryDarkColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
        side: BorderSide(color: AppColor.blackColor, width: 1),
      ),
    ),
    bottomAppBarTheme: BottomAppBarThemeData(color: AppColor.primaryDarkColor),

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColor.whiteColor,
      unselectedItemColor: AppColor.whiteColor,
      selectedLabelStyle: AppStyle.bold12white,
      unselectedLabelStyle: AppStyle.bold12white,
      backgroundColor: AppColor.transparentColor,
      elevation: 0,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColor.primaryDarkColor,
      foregroundColor: AppColor.whiteColor,
    ),
  );
}

// class AppTheme {
//   static ThemeData lightMode = ThemeData(
//       canvasColor: AppColor.whiteColor,
//       secondaryHeaderColor: AppColor.whiteColor,
//       primaryColor: AppColor.primaryLightColor,
//       scaffoldBackgroundColor: AppColor.whiteColor,
//       appBarTheme: AppBarTheme(
//           iconTheme: IconThemeData(color: AppColor.primaryLightColor)),
//       ////////////////////////////////
//       textTheme: TextTheme(
//           displayLarge: AppStyle.bold20white,
//           bodyLarge: AppStyle.bold18primary,
//           headlineLarge: AppStyle.bold20black,
//           bodyMedium: AppStyle.bold14white,
//           bodySmall: AppStyle.bold14primary),
//       ////////////////////////////////
//       bottomAppBarTheme: BottomAppBarThemeData(color: AppColor.primaryLightColor),
//       bottomNavigationBarTheme: BottomNavigationBarThemeData(
//         type: BottomNavigationBarType.fixed,
//         selectedLabelStyle: AppStyle.bold12white,
//         unselectedLabelStyle: AppStyle.bold12white,
//         backgroundColor: AppColor.transparentColor,
//       ),
//       floatingActionButtonTheme: FloatingActionButtonThemeData(
//         backgroundColor: AppColor.primaryLightColor,
//         foregroundColor: AppColor.whiteColor,
//       ));
//
//   static ThemeData darkMode = ThemeData(
//       canvasColor: AppColor.primaryLightColor,
//       secondaryHeaderColor: AppColor.whiteColor,
//       primaryColor: AppColor.primaryDarkColor,
//       scaffoldBackgroundColor: AppColor.primaryDarkColor,
//       appBarTheme: AppBarTheme(
//           iconTheme: IconThemeData(color: AppColor.primaryLightColor)),
//       ////////////////////////////////
//       textTheme: TextTheme(
//           displayLarge: AppStyle.bold20white,
//           bodyLarge: AppStyle.bold18white,
//           headlineLarge: AppStyle.bold20white,
//           bodyMedium: AppStyle.bold14white,
//           bodySmall: AppStyle.bold14white),
//       ////////////////////////////////
//       bottomAppBarTheme: BottomAppBarThemeData(color: AppColor.primaryDarkColor),
//       bottomNavigationBarTheme: BottomNavigationBarThemeData(
//         type: BottomNavigationBarType.fixed,
//         backgroundColor: AppColor.transparentColor,
//         selectedLabelStyle: AppStyle.bold12white,
//         showUnselectedLabels: true,
//         unselectedLabelStyle: AppStyle.bold12white,
//       ),
//       floatingActionButtonTheme: FloatingActionButtonThemeData(
//         backgroundColor: AppColor.primaryDarkColor,
//         foregroundColor: AppColor.whiteColor,
//       ));
// }
