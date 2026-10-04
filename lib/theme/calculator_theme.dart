import 'package:flutter/material.dart';

class CalculatorTheme extends ThemeExtension<CalculatorTheme> {
  final Color scaffoldBgColor;
  final Color displayBgColor;
  final Color displayTextColor;
  final Color keypadBgColor;
  final Color defaultKeyColor;
  final Color defaultKeyTextColor;
  final Color operatorKeyColor;
  final Color clearKeyColor;
  final Color evaluateKeyColor;
  final Color scientificTrayBgColor;
  final Color lightShadow;
  final Color darkShadow;

  const CalculatorTheme({
    required this.scaffoldBgColor,
    required this.displayBgColor,
    required this.displayTextColor,
    required this.keypadBgColor,
    required this.defaultKeyColor,
    required this.defaultKeyTextColor,
    required this.operatorKeyColor,
    required this.clearKeyColor,
    required this.evaluateKeyColor,
    required this.scientificTrayBgColor,
    required this.lightShadow,
    required this.darkShadow,
  });

  @override
  CalculatorTheme copyWith({
    Color? scaffoldBgColor,
    Color? displayBgColor,
    Color? displayTextColor,
    Color? keypadBgColor,
    Color? defaultKeyColor,
    Color? defaultKeyTextColor,
    Color? operatorKeyColor,
    Color? clearKeyColor,
    Color? evaluateKeyColor,
    Color? scientificTrayBgColor,
    Color? lightShadow,
    Color? darkShadow,
  }) {
    return CalculatorTheme(
      scaffoldBgColor: scaffoldBgColor ?? this.scaffoldBgColor,
      displayBgColor: displayBgColor ?? this.displayBgColor,
      displayTextColor: displayTextColor ?? this.displayTextColor,
      keypadBgColor: keypadBgColor ?? this.keypadBgColor,
      defaultKeyColor: defaultKeyColor ?? this.defaultKeyColor,
      defaultKeyTextColor: defaultKeyTextColor ?? this.defaultKeyTextColor,
      operatorKeyColor: operatorKeyColor ?? this.operatorKeyColor,
      clearKeyColor: clearKeyColor ?? this.clearKeyColor,
      evaluateKeyColor: evaluateKeyColor ?? this.evaluateKeyColor,
      scientificTrayBgColor:
          scientificTrayBgColor ?? this.scientificTrayBgColor,
      lightShadow: lightShadow ?? this.lightShadow,
      darkShadow: darkShadow ?? this.darkShadow,
    );
  }

  @override
  CalculatorTheme lerp(ThemeExtension<CalculatorTheme>? other, double t) {
    if (other is! CalculatorTheme) return this;
    return CalculatorTheme(
      scaffoldBgColor: Color.lerp(scaffoldBgColor, other.scaffoldBgColor, t)!,
      displayBgColor: Color.lerp(displayBgColor, other.displayBgColor, t)!,
      displayTextColor: Color.lerp(
        displayTextColor,
        other.displayTextColor,
        t,
      )!,
      keypadBgColor: Color.lerp(keypadBgColor, other.keypadBgColor, t)!,
      defaultKeyColor: Color.lerp(defaultKeyColor, other.defaultKeyColor, t)!,
      defaultKeyTextColor: Color.lerp(
        defaultKeyTextColor,
        other.defaultKeyTextColor,
        t,
      )!,
      operatorKeyColor: Color.lerp(
        operatorKeyColor,
        other.operatorKeyColor,
        t,
      )!,
      clearKeyColor: Color.lerp(clearKeyColor, other.clearKeyColor, t)!,
      evaluateKeyColor: Color.lerp(
        evaluateKeyColor,
        other.evaluateKeyColor,
        t,
      )!,
      scientificTrayBgColor: Color.lerp(
        scientificTrayBgColor,
        other.scientificTrayBgColor,
        t,
      )!,
      lightShadow: Color.lerp(lightShadow, other.lightShadow, t)!,
      darkShadow: Color.lerp(darkShadow, other.darkShadow, t)!,
    );
  }

  static const CalculatorTheme light = CalculatorTheme(
    scaffoldBgColor: Color(0xFFE0E5EC),
    displayBgColor: Color(0xFF8AAF7E),
    displayTextColor: Color(0xFF1C3A1A),
    keypadBgColor: Color(0xFFE0E5EC),
    defaultKeyColor: Color(0xFFE0E5EC),
    defaultKeyTextColor: Color(0xFF2C3E50),
    operatorKeyColor: Color(0xFFE0E5EC),
    clearKeyColor: Color(0xFFE57373),
    evaluateKeyColor: Color(0xFF5B8DEF),
    scientificTrayBgColor: Color(0x18000000),
    lightShadow: Color(0xFFFFFFFF),
    darkShadow: Color(0xFFA3B1C6),
  );

  static const CalculatorTheme dark = CalculatorTheme(
    scaffoldBgColor: Color(0xFF1E2128),
    displayBgColor: Color(0xFF6A9E60),
    displayTextColor: Color(0xFF0F2410),
    keypadBgColor: Color(0xFF1E2128),
    defaultKeyColor: Color(0xFF1E2128),
    defaultKeyTextColor: Color(0xFFCDD5E0),
    operatorKeyColor: Color(0xFF1E2128),
    clearKeyColor: Color(0xFFB04040),
    evaluateKeyColor: Color(0xFF3A6BC9),
    scientificTrayBgColor: Color(0x18FFFFFF),
    lightShadow: Color(0xFF2A2F3A),
    darkShadow: Color(0xFF12151A),
  );
}
