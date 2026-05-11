import 'package:flutter/material.dart';
import 'package:media_alacarte_assignment/core/constants/color_constants.dart';
import 'package:media_alacarte_assignment/core/constants/string_constants.dart';
import 'package:media_alacarte_assignment/core/utils/responsive_config.dart';


class AppTheme {
  static ThemeData darkTheme(BuildContext context) {
    final r = context.responsive;

    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: ColorConstants.blackColor,
      primaryColor: ColorConstants.primarycolor,
      fontFamily: StringConstants.inter,

      appBarTheme: AppBarTheme(
        backgroundColor: ColorConstants.blackColor,
        iconTheme: const IconThemeData(color: Colors.white),
        titleTextStyle: TextStyle(
          fontFamily: StringConstants.inter,
          color: Colors.white,
          fontSize: r.scaleFont(18), // responsive
          fontWeight: FontWeight.bold,
        ),
        elevation: 0,
      ),

      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: ColorConstants.blackColor,
        selectedItemColor: ColorConstants.primarycolor,
        unselectedItemColor: ColorConstants.unSelectProgressBarColor,
        selectedIconTheme: IconThemeData(size: r.scaleSize(24)),
      ),

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: ColorConstants.primarycolor,
      ),

      textTheme: TextTheme(
        displayLarge: TextStyle(
          fontFamily: StringConstants.inter,
          fontWeight: FontWeight.bold,
          fontSize: r.scaleFont(32), // responsive
          color: ColorConstants.textColor,
        ),
        headlineSmall: TextStyle(
          fontFamily: StringConstants.inter,
          fontWeight: FontWeight.w600,
          fontSize: r.scaleFont(20),
          color: ColorConstants.textColor,
        ),
        bodyMedium: TextStyle(
          fontFamily: StringConstants.poppins,
          fontWeight: FontWeight.w400,
          fontSize: r.scaleFont(16),
          height: 1,
          color: ColorConstants.textColor,
        ),
        bodySmall: TextStyle(
          fontFamily: StringConstants.poppins,
          fontWeight: FontWeight.w300,
          fontSize: r.scaleFont(14),
          height: 1.47,
          color: ColorConstants.textColor,
        ),
        displayMedium: TextStyle(
          fontFamily: StringConstants.poppins,
          fontWeight: FontWeight.w600,
          fontSize: r.scaleFont(32),
          height: 1.47,
          color: ColorConstants.whiteColor,
        ),
      ),

      dividerColor: Colors.grey.shade800,
      iconTheme: const IconThemeData(color: Colors.white),
    );
  }
}
