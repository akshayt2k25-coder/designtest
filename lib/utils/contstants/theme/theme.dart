import 'package:design/utils/contstants/colors.dart';
import 'package:design/utils/contstants/theme/widget_theme/check_box_theme.dart';
import 'package:design/utils/contstants/theme/widget_theme/chip_theme.dart';
import 'package:design/utils/contstants/theme/widget_theme/text_theme.dart';
import 'package:flutter/material.dart';

class UAppTheme {
  // private constructor
  UAppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Roboto',
    brightness: Brightness.light,
    primaryColor: UColors.primary,
    disabledColor: UColors.grey,
    checkboxTheme: UCheckboxTheme.lightCheckboxTheme,
    textTheme: UTextTheme.lightTextTheme,
    chipTheme: UChipTheme.lightChipTheme,
    scaffoldBackgroundColor: UColors.primary,
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Roboto',
    brightness: Brightness.dark,
    primaryColor: UColors.primary,
    disabledColor: UColors.grey,
    textTheme: UTextTheme.darkTextTheme,
    chipTheme: UChipTheme.darkChipTheme,
    checkboxTheme: UCheckboxTheme.darkCheckboxTheme,
    scaffoldBackgroundColor: UColors.black,
  );
}
