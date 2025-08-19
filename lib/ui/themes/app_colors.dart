import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shiphouse_demo/utils/constants.dart';

class AppColors {
  static Color primary = const Color(0xFF4F7FFF);
  static Color secondary = const Color(0xFF252B3D);
  static Color text = const Color(0xFFF2F2F2);
  static Color secText = const Color(0xFFD9D9D9);
  static Color whiteText = const Color(0xFFFAFBFC);
  static Color gray = const Color(0xFF999999);
  static Color bg = const Color(0xFF1E2337);
  static Color black = const Color(0xFF000000);
  static Color white = const Color(0xFFFFFFFF);
  static Color red = const Color(0xFFE53E3E);
  static Color darkRed = const Color(0xFFC53030);
  static Color cardBg = const Color(0xFF2A3142);
  static Color cardVariant = const Color(0xFF2E3447);
  static Color borderGray = const Color(0xFF3A4555);
  static Color darkBG = const Color(0xFF0A0B0F);
  static Color darkSec = const Color(0xFF1F2937);

  ///
  static MaterialColor generateMaterialColor() {
    return MaterialColor(primary.hashCode, {
      50: tintColor(primary, 0.9),
      100: tintColor(primary, 0.8),
      200: tintColor(primary, 0.6),
      300: tintColor(primary, 0.4),
      400: tintColor(primary, 0.2),
      500: primary,
      600: shadeColor(primary, 0.1),
      700: shadeColor(primary, 0.2),
      800: shadeColor(primary, 0.3),
      900: shadeColor(primary, 0.4),
    });
  }

  static int tintValue(int value, double factor) {
    return max(0, min((value + ((255 - value) * factor)).round(), 255));
  }

  static Color tintColor(Color color, double factor) {
    return Color.fromARGB(
      _extractAlpha(color),
      _adjustTintValue(_extractRed(color), factor),
      _adjustTintValue(_extractGreen(color), factor),
      _adjustTintValue(_extractBlue(color), factor),
    );
  }

  static int shadeValue(int value, double factor) {
    return max(0, min(value - (value * factor).round(), 255));
  }

  static Color shadeColor(Color color, double factor) {
    return Color.fromARGB(
      _extractAlpha(color),
      _adjustShadeValue(_extractRed(color), factor),
      _adjustShadeValue(_extractGreen(color), factor),
      _adjustShadeValue(_extractBlue(color), factor),
    );
  }

  static int _extractAlpha(Color color) => (color.hashCode >> 24) & 0xFF;

  static int _adjustTintValue(int value, double factor) {
    return max(0, min((value + ((255 - value) * factor)).round(), 255));
  }

  static int _adjustShadeValue(int value, double factor) {
    return max(0, min(value - (value * factor).round(), 255));
  }

  static int _extractRed(Color color) => (color.hashCode >> 16) & 0xFF;

  static int _extractGreen(Color color) => (color.hashCode >> 8) & 0xFF;

  static int _extractBlue(Color color) => color.hashCode & 0xFF;

  /// THEME DATA
  static ThemeData themeData = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: primary, brightness: Brightness.dark),
    primarySwatch: generateMaterialColor(),
    brightness: Brightness.dark,
    appBarTheme: AppBarTheme(backgroundColor: Colors.transparent, surfaceTintColor: Colors.transparent),
    useMaterial3: true,
    fontFamily: AppFonts.poppins,
    scaffoldBackgroundColor: bg,
  );
}
