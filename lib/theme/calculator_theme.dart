import 'package:flutter/material.dart';

class CalculatorTheme extends ThemeExtension<CalculatorTheme> {
  final Color displayBgColor;
  final Color displayTextColor;
  final Color keypadBgColor;
  final Color defaultKeyColor;
  final Color defaultKeyTextColor;
  final Color operatorKeyColor;
  final Color clearKeyColor;
  final Color evaluateKeyColor;
  final Color scientificTrayBgColor;

  const CalculatorTheme({
    required this.displayBgColor,
    required this.displayTextColor,
    required this.keypadBgColor,
    required this.defaultKeyColor,
    required this.defaultKeyTextColor,
    required this.operatorKeyColor,
    required this.clearKeyColor,
    required this.evaluateKeyColor,
    required this.scientificTrayBgColor,
  });

  @override
  CalculatorTheme copyWith({
    Color? displayBgColor,
    Color? displayTextColor,
    Color? keypadBgColor,
    Color? defaultKeyColor,
    Color? defaultKeyTextColor,
    Color? operatorKeyColor,
    Color? clearKeyColor,
    Color? evaluateKeyColor,
    Color? scientificTrayBgColor,
  }) {
    return CalculatorTheme(
      displayBgColor: displayBgColor ?? this.displayBgColor,
      displayTextColor: displayTextColor ?? this.displayTextColor,
      keypadBgColor: keypadBgColor ?? this.keypadBgColor,
      defaultKeyColor: defaultKeyColor ?? this.defaultKeyColor,
      defaultKeyTextColor: defaultKeyTextColor ?? this.defaultKeyTextColor,
      operatorKeyColor: operatorKeyColor ?? this.operatorKeyColor,
      clearKeyColor: clearKeyColor ?? this.clearKeyColor,
      evaluateKeyColor: evaluateKeyColor ?? this.evaluateKeyColor,
      scientificTrayBgColor: scientificTrayBgColor ?? this.scientificTrayBgColor,
    );
  }

  @override
  CalculatorTheme lerp(ThemeExtension<CalculatorTheme>? other, double t) {
    if (other is! CalculatorTheme) {
      return this;
    }
    return CalculatorTheme(
      displayBgColor: Color.lerp(displayBgColor, other.displayBgColor, t)!,
      displayTextColor: Color.lerp(displayTextColor, other.displayTextColor, t)!,
      keypadBgColor: Color.lerp(keypadBgColor, other.keypadBgColor, t)!,
      defaultKeyColor: Color.lerp(defaultKeyColor, other.defaultKeyColor, t)!,
      defaultKeyTextColor: Color.lerp(defaultKeyTextColor, other.defaultKeyTextColor, t)!,
      operatorKeyColor: Color.lerp(operatorKeyColor, other.operatorKeyColor, t)!,
      clearKeyColor: Color.lerp(clearKeyColor, other.clearKeyColor, t)!,
      evaluateKeyColor: Color.lerp(evaluateKeyColor, other.evaluateKeyColor, t)!,
      scientificTrayBgColor: Color.lerp(scientificTrayBgColor, other.scientificTrayBgColor, t)!,
    );
  }

  static const CalculatorTheme light = CalculatorTheme(
    displayBgColor: Color(0xFF9EAC8E),
    displayTextColor: Color(0xFF2B3A22),
    keypadBgColor: Color(0xFFD4CBB3),
    defaultKeyColor: Color(0xFFEBE5D9),
    defaultKeyTextColor: Color(0xFF333333),
    operatorKeyColor: Color(0xFFE0E0E0), 
    clearKeyColor: Color(0xFFD67D7D),
    evaluateKeyColor: Color(0xFF7DADD6),
    scientificTrayBgColor: Color(0x1F000000), // Colors.black12
  );

  static const CalculatorTheme dark = CalculatorTheme(
    displayBgColor: Color(0xFF232528),
    displayTextColor: Color(0xFFE2E8F0),
    keypadBgColor: Color(0xFF1A1A1A),
    defaultKeyColor: Color(0xFF2D2D2D),
    defaultKeyTextColor: Color(0xFFE0E0E0),
    operatorKeyColor: Color(0xFF3D3D3D),
    clearKeyColor: Color(0xFF8B4545),
    evaluateKeyColor: Color(0xFF4A6B8C),
    scientificTrayBgColor: Color(0x1FFFFFFF), // Colors.white12
  );
}
