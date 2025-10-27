import 'package:flutter/material.dart';

class AppFont {
  // Nome della famiglia del font (come definito nel pubspec)
  static const String primaryFontFamily = 'RobotoCondensed';

  // Titolo principale
  static TextStyle title1({Color color = Colors.black}) {
    return TextStyle(
      fontFamily: primaryFontFamily,
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: color,
    );
  }

  // Sottotitoli / Label
  static TextStyle subtitle1({Color color = Colors.black}) {
    return TextStyle(
      fontFamily: primaryFontFamily,
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  // Testo normale
  static TextStyle body1({Color color = Colors.black}) {
    return TextStyle(
      fontFamily: primaryFontFamily,
      fontSize: 16,
      fontWeight: FontWeight.normal,
      color: color,
    );
  }

  // Testo piccolo
  static TextStyle small1({Color color = Colors.black}) {
    return TextStyle(
      fontFamily: primaryFontFamily,
      fontSize: 13,
      fontWeight: FontWeight.w400,
      color: color,
    );
  }
}
