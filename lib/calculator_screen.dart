import 'package:flutter/material.dart';
import 'package:mechenical_calculator/calculator_logic.dart';
import 'package:mechenical_calculator/widgets/mechanical_key.dart';
import 'package:mechenical_calculator/theme/calculator_theme.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> with SingleTickerProviderStateMixin {
  final CalculatorLogic _logic = CalculatorLogic();
  bool _isExpanded = false;
  late AnimationController _expandController;
  late Animation<double> _expandAnimation;

  @override
  void initState() {
    super.initState();
    _expandController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _expandAnimation = CurvedAnimation(
      parent: _expandController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _expandController.dispose();
    super.dispose();
  }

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

  void _toggleExpand() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _expandController.forward();
      } else {
        _expandController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<CalculatorTheme>() ?? CalculatorTheme.light;
    return Scaffold(
      backgroundColor: theme.keypadBgColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildDisplay(),
            _buildScientificTray(),
            Expanded(child: _buildKeypad()),
          ],
        ),
      ),
    );
  }

  Widget _buildDisplay() {
    final theme = Theme.of(context).extension<CalculatorTheme>() ?? CalculatorTheme.light;
    return Container(
      margin: const EdgeInsets.all(24.0),
      padding: const EdgeInsets.all(16.0),
      height: 120,
      decoration: BoxDecoration(
        color: theme.displayBgColor,
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(color: Colors.black38, width: 3),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            offset: Offset(2, 2),
            blurRadius: 4,
          ),
        ],
      ),
      alignment: Alignment.bottomRight,
      child: Text(
        _logic.input,
        style: TextStyle(
          color: theme.displayTextColor,
          fontSize: 48,
          fontFamily: 'Courier',
          fontWeight: FontWeight.bold,
          shadows: [
            Shadow(
              color: theme.displayTextColor.withAlpha(76),
              offset: const Offset(1, 1),
              blurRadius: 2,
            ),
          ],
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildScientificKey(String label) {
    final theme = Theme.of(context).extension<CalculatorTheme>() ?? CalculatorTheme.light;
    return _buildKey(label, color: theme.operatorKeyColor, width: 60, height: 50);
  }

  Widget _buildScientificTray() {
    final theme = Theme.of(context).extension<CalculatorTheme>() ?? CalculatorTheme.light;
    return SizeTransition(
      sizeFactor: _expandAnimation,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
        color: theme.scientificTrayBgColor,
        width: double.infinity,
        child: Wrap(
          spacing: 12.0,
          runSpacing: 12.0,
          alignment: WrapAlignment.center,
          children: [
            _buildScientificKey('sin'),
            _buildScientificKey('cos'),
            _buildScientificKey('tan'),
            _buildScientificKey('^'),
            _buildScientificKey('sqrt'),
            _buildScientificKey('('),
            _buildScientificKey(')'),
          ],
        ),
      ),
    );
  }

  Widget _buildKeypad() {
    final theme = Theme.of(context).extension<CalculatorTheme>() ?? CalculatorTheme.light;
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _buildKey('C', color: theme.clearKeyColor, onTap: _onClear)),
                const SizedBox(width: 12),
                Expanded(child: _buildKey('DEL', color: theme.clearKeyColor, onTap: _onDelete)),
                const SizedBox(width: 12),
                Expanded(child: _buildKey('EXP', color: theme.operatorKeyColor, onTap: _toggleExpand, isExpandButton: true)),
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
                Expanded(child: _buildKey('=', color: theme.evaluateKeyColor, onTap: _onEvaluate)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKey(String label, {Color? color, VoidCallback? onTap, double? width, double? height, bool isExpandButton = false}) {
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
