import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_styles.dart';

class AppTheme{
  static final ThemeData darkTheme = ThemeData(
      appBarTheme: AppBarTheme(
          iconTheme: IconThemeData(
              color: AppColors.primaryLight
          )
      ),
      splashColor: AppColors.primaryLight,
      brightness: Brightness.dark,
      primaryColor: AppColors.primaryDark,
      dividerColor: AppColors.primaryDark,
      indicatorColor: AppColors.whiteColor,
      cardColor: AppColors.whiteColor,
      scaffoldBackgroundColor: AppColors.primaryDark,
      focusColor: AppColors.primaryDark,
      textTheme: TextTheme(
          headlineLarge: AppStyles.bold20white,
          headlineMedium: AppStyles.medium16white,
          headlineSmall: AppStyles.medium16white,
          bodyLarge: AppStyles.bold16white,
          titleMedium: AppStyles.bold16primarydark,
          titleSmall: AppStyles.medium16white,
          bodyMedium: AppStyles.medium16white

      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: AppColors.primaryDark,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppColors.whiteColor,
          unselectedItemColor: AppColors.whiteColor
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primaryDark,
        shape:StadiumBorder(
            side: BorderSide(color: AppColors.whiteColor,width: 6)
        ),
      )
  );
  static final ThemeData lightTheme = ThemeData(
      appBarTheme: AppBarTheme(
          iconTheme: IconThemeData(
              color: AppColors.primaryLight
          )
      ),
      splashColor: AppColors.greyColor,
      brightness: Brightness.light,
      primaryColor: AppColors.primaryLight,
      dividerColor: AppColors.whiteColor,
      indicatorColor: AppColors.greyColor,
      cardColor: AppColors.blackColor,
      scaffoldBackgroundColor: AppColors.whiteColor,
      focusColor: AppColors.whiteColor,
      textTheme: TextTheme(
          headlineLarge: AppStyles.bold20black,
          headlineMedium: AppStyles.medium16primary,
          headlineSmall: AppStyles.medium16black,
          bodyLarge: AppStyles.bold16black,
          titleMedium: AppStyles.bold16white,
          titleSmall: AppStyles.medium16black,
          bodyMedium: AppStyles.medium16grey


      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: AppColors.primaryLight,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppColors.whiteColor,
          unselectedItemColor: AppColors.whiteColor
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primaryLight,
        shape:StadiumBorder(
            side: BorderSide(color: AppColors.whiteColor,width: 6)
        ),
      )
  );
}