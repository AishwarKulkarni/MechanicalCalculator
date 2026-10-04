import 'package:flutter/material.dart';
import 'package:mechenical_calculator/calculator_logic.dart';
import 'package:mechenical_calculator/widgets/mechanical_key.dart';
import 'package:mechenical_calculator/theme/calculator_theme.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:auto_size_text/auto_size_text.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final CalculatorLogic _logic = CalculatorLogic();

  void _onKeyPress(String value) {
    setState(() {
      _logic.append(value);
    });
  }

  void _onClear() {
    setState(() {
      _logic.clear();
    });
  }

  void _onDelete() {
    setState(() {
      _logic.delete();
    });
  }

  void _onEvaluate() {
    setState(() {
      _logic.evaluate();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme =
        Theme.of(context).extension<CalculatorTheme>() ?? CalculatorTheme.light;
    return Scaffold(
      backgroundColor: theme.scaffoldBgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: Icon(Icons.menu, color: theme.displayTextColor),
              onPressed: () => Scaffold.of(context).openDrawer(),
            );
          },
        ),
      ),
      drawer: Drawer(
        backgroundColor: theme.scaffoldBgColor,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: theme.keypadBgColor,
                border: Border(
                  bottom: BorderSide(color: theme.darkShadow, width: 2),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(
                    Icons.calculate_outlined,
                    size: 48,
                    color: theme.operatorKeyColor,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Mechanical Calc',
                    style: GoogleFonts.vt323(
                      textStyle: TextStyle(
                        color: theme.displayTextColor,
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.history, color: theme.displayTextColor),
              title: Text(
                'History',
                style: TextStyle(
                  color: theme.displayTextColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.settings, color: theme.displayTextColor),
              title: Text(
                'Settings',
                style: TextStyle(
                  color: theme.displayTextColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.info_outline, color: theme.displayTextColor),
              title: Text(
                'About',
                style: TextStyle(
                  color: theme.displayTextColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildDisplay(),

            SizedBox(
              height: MediaQuery.of(context).size.height * 0.55,
              child: _buildKeypad(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDisplay() {
    final theme =
        Theme.of(context).extension<CalculatorTheme>() ?? CalculatorTheme.light;
    const outerRadius = BorderRadius.all(Radius.circular(20.0));
    const innerRadius = BorderRadius.all(Radius.circular(14.0));

    return Container(
      margin: const EdgeInsets.fromLTRB(24.0, 24.0, 24.0, 12.0),
      height: 150,
      decoration: BoxDecoration(
        borderRadius: outerRadius,
        color: theme.scaffoldBgColor,
        boxShadow: [
          BoxShadow(
            color: theme.darkShadow,
            offset: const Offset(6, 6),
            blurRadius: 14,
          ),
          BoxShadow(
            color: theme.lightShadow,
            offset: const Offset(-6, -6),
            blurRadius: 14,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ClipRRect(
          borderRadius: innerRadius,
          child: Stack(
            children: [
              CustomPaint(
                painter: _LcdTexturePainter(baseColor: theme.displayBgColor),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(borderRadius: innerRadius),
                  padding: const EdgeInsets.fromLTRB(16.0, 12.0, 16.0, 14.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Result',
                        style: TextStyle(
                          color: theme.displayTextColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.8,
                        ),
                      ),
                      const Spacer(),
                      Stack(
                        alignment: Alignment.centerRight,
                        children: [
                          Text(
                            '8888888888',
                            style: GoogleFonts.vt323(
                              textStyle: TextStyle(
                                color: theme.displayTextColor.withAlpha(30),
                                fontSize: 46,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.0,
                              ),
                            ),
                            maxLines: 1,
                          ),
                          SizedBox(
                            width: double.infinity,
                            child: AutoSizeText(
                              _logic.input,
                              textAlign: TextAlign.right,
                              style: GoogleFonts.vt323(
                                textStyle: TextStyle(
                                  color: theme.displayTextColor,
                                  fontSize: 46,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.0,
                                ),
                              ),
                              minFontSize: 24,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Positioned.fill(
                child: CustomPaint(
                  painter: _InnerShadowPainter(
                    borderRadius: 14.0,
                    shadowColor: theme.darkShadow,
                  ),
                ),
              ),
              Positioned.fill(child: CustomPaint(painter: _GlarePainter())),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildKeypad() {
    final theme =
        Theme.of(context).extension<CalculatorTheme>() ?? CalculatorTheme.light;
    return Container(
      margin: const EdgeInsets.fromLTRB(24.0, 12.0, 24.0, 24.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: theme.keypadBgColor,
        borderRadius: BorderRadius.circular(24.0),
        boxShadow: [
          BoxShadow(
            color: theme.lightShadow,
            offset: const Offset(-6, -6),
            blurRadius: 12,
          ),
          BoxShadow(
            color: theme.darkShadow,
            offset: const Offset(6, 6),
            blurRadius: 12,
          ),
        ],
      ),
      child: Column(
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _buildKey(
                    'C',
                    color: theme.clearKeyColor,
                    onTap: _onClear,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildKey(
                    'DEL',
                    color: theme.clearKeyColor,
                    onTap: _onDelete,
                  ),
                ),
                const SizedBox(width: 12),

                Expanded(child: _buildKey('/', color: theme.operatorKeyColor)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _buildKey('7')),
                const SizedBox(width: 12),
                Expanded(child: _buildKey('8')),
                const SizedBox(width: 12),
                Expanded(child: _buildKey('9')),
                const SizedBox(width: 12),
                Expanded(child: _buildKey('*', color: theme.operatorKeyColor)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _buildKey('4')),
                const SizedBox(width: 12),
                Expanded(child: _buildKey('5')),
                const SizedBox(width: 12),
                Expanded(child: _buildKey('6')),
                const SizedBox(width: 12),
                Expanded(child: _buildKey('-', color: theme.operatorKeyColor)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _buildKey('1')),
                const SizedBox(width: 12),
                Expanded(child: _buildKey('2')),
                const SizedBox(width: 12),
                Expanded(child: _buildKey('3')),
                const SizedBox(width: 12),
                Expanded(child: _buildKey('+', color: theme.operatorKeyColor)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(flex: 2, child: _buildKey('0')),
                const SizedBox(width: 12),
                Expanded(child: _buildKey('.')),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildKey(
                    '=',
                    color: theme.evaluateKeyColor,
                    onTap: _onEvaluate,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKey(
    String label, {
    Color? color,
    VoidCallback? onTap,
    double? width,
    double? height,
    bool isExpandButton = false,
  }) {
    return MechanicalKey(
      label: label,
      color: color,
      width: width,
      height: height,
      isExpandButton: isExpandButton,
      onTap: onTap ?? () => _onKeyPress(label),
    );
  }
}

class _LcdTexturePainter extends CustomPainter {
  final Color baseColor;

  _LcdTexturePainter({required this.baseColor});

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = baseColor);

    final linePaint = Paint()
      ..color = Colors.black.withAlpha(18)
      ..strokeWidth = 1.0;

    for (double x = 0; x < size.width; x += 2.5) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), linePaint);
    }

    for (double y = 0; y < size.height; y += 2.5) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
    }

    final highlightPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.white.withAlpha(40),
          Colors.transparent,
          Colors.black.withAlpha(25),
        ],
        stops: const [0.0, 0.5, 1.0],
      ).createShader(Offset.zero & size);

    canvas.drawRect(Offset.zero & size, highlightPaint);
  }

  @override
  bool shouldRepaint(_LcdTexturePainter oldDelegate) =>
      oldDelegate.baseColor != baseColor;
}

class _InnerShadowPainter extends CustomPainter {
  final double borderRadius;
  final Color shadowColor;

  _InnerShadowPainter({required this.borderRadius, required this.shadowColor});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(borderRadius));

    canvas.saveLayer(rect, Paint());

    final outerPath = Path()..addRect(rect.inflate(20));
    final innerPath = Path()..addRRect(rrect);
    final cutPath = Path.combine(
      PathOperation.difference,
      outerPath,
      innerPath,
    );

    final topLeftPaint = Paint()
      ..color = shadowColor.withAlpha(180)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12);

    canvas.drawPath(cutPath.shift(const Offset(10, 10)), topLeftPaint);

    final bottomRightPaint = Paint()
      ..color = Colors.white.withAlpha(60)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);

    canvas.drawPath(cutPath.shift(const Offset(-8, -8)), bottomRightPaint);

    final clipPaint = Paint()..blendMode = BlendMode.dstIn;
    canvas.drawRRect(rrect, clipPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(_InnerShadowPainter oldDelegate) =>
      oldDelegate.shadowColor != shadowColor ||
      oldDelegate.borderRadius != borderRadius;
}

class _GlarePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..blendMode = BlendMode.screen
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Colors.white.withAlpha(50), Colors.transparent],
        stops: const [0.0, 0.5],
      ).createShader(Offset.zero & size);

    canvas.drawRect(Offset.zero & size, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
