import 'package:flutter/material.dart';

abstract class AppThemes {
  static final ThemeData _dark = ThemeData.dark();
  static final ThemeData _light = ThemeData.dark();
  static ThemeData dark() {
    return _dark;
  }

  static ThemeData light() {
    return _light;
  }
}
