import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mechenical_calculator/theme/calculator_theme.dart';
import 'package:mechenical_calculator/audio_manager.dart';

class MechanicalKey extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final Color? color;
  final Color? textColor;
  final double? width;
  final double? height;
  final bool isExpandButton;

  const MechanicalKey({
    super.key,
    required this.label,
    required this.onTap,
    this.color,
    this.textColor,
    this.width,
    this.height,
    this.isExpandButton = false,
  });

  @override
  State<MechanicalKey> createState() => _MechanicalKeyState();
}

class _MechanicalKeyState extends State<MechanicalKey> with SingleTickerProviderStateMixin {
  bool _isPressed = false;

  void _handleTapDown(TapDownDetails details) {
    setState(() {
      _isPressed = true;
    });
    AudioManager().playKeySound(widget.label);
  }

  void _handleTapUp(TapUpDetails details) {
    setState(() {
      _isPressed = false;
    });
    widget.onTap();
  }

  void _handleTapCancel() {
    setState(() {
      _isPressed = false;
    });
  }



  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<CalculatorTheme>() ?? CalculatorTheme.light;
    final Color topColor = widget.color ?? theme.defaultKeyColor;
    final Color currentTextColor = widget.textColor ?? theme.defaultKeyTextColor;
    final Color sideColor = _darken(topColor, 0.15);
    final Color shadowColor = Colors.black.withAlpha(102);

    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 50),
        width: widget.width,
        height: widget.height,
        margin: EdgeInsets.only(
          top: _isPressed ? 6.0 : 0.0,
          bottom: _isPressed ? 0.0 : 6.0,
        ),
        decoration: BoxDecoration(
          color: topColor,
          borderRadius: BorderRadius.circular(8.0),
          border: Border.all(color: Colors.black12, width: 1),
          boxShadow: _isPressed
              ? [
                  BoxShadow(
                    color: shadowColor,
                    offset: const Offset(0, 1),
                    blurRadius: 1,
                  ),
                ]
              : [
                  BoxShadow(
                    color: sideColor,
                    offset: const Offset(0, 6),
                    blurRadius: 0,
                  ),
                  BoxShadow(
                    color: shadowColor,
                    offset: const Offset(0, 8),
                    blurRadius: 4,
                  ),
                ],
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: SvgPicture.asset(
                'assets/key.svg',
                fit: BoxFit.fill,
                colorFilter: ColorFilter.mode(topColor, BlendMode.modulate),
              ),
            ),
            Center(
              child: Text(
                widget.label,
                style: TextStyle(
                  color: currentTextColor,
                  fontSize: widget.isExpandButton ? 18 : 24,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Courier',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _darken(Color color, [double amount = .1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(color);
    final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return hslDark.toColor();
  }
}
