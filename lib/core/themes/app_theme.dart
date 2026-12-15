import 'package:flutter/material.dart';

import 'light_theme.dart';
import 'dark_theme.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme = LightTheme.theme;
  static ThemeData darkTheme = DarkTheme.theme;
}
