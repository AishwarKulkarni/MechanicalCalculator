import 'package:math_expressions/math_expressions.dart';

class CalculatorLogic {
  String _input = '';

  String get input => _input.isEmpty ? '0' : _input;

  void append(String value) {
    if (_input == 'Error') {
      _input = '';
    }
    
    if (_input.isEmpty && (value == '*' || value == '/' || value == '+' || value == '^')) {
      return;
    }

    if (['sin', 'cos', 'tan', 'sqrt'].contains(value)) {
      _input += '$value(';
    } else {
      _input += value;
    }
  }

  void clear() {
    _input = '';
  }

  void delete() {
    if (_input.isNotEmpty && _input != 'Error') {
      if (_input.endsWith('sin(') || _input.endsWith('cos(') || _input.endsWith('tan(')) {
        _input = _input.substring(0, _input.length - 4);
      } else if (_input.endsWith('sqrt(')) {
        _input = _input.substring(0, _input.length - 5);
      } else {
        _input = _input.substring(0, _input.length - 1);
      }
    }
  }

  String evaluate() {
    if (_input.isEmpty || _input == 'Error') return _input;

    try {
      GrammarParser p = GrammarParser();
      Expression exp = p.parse(_input);
      
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);
      
      String result = eval.toString();
      if (result.endsWith('.0')) {
        result = result.substring(0, result.length - 2);
      }
      
      _input = result;
      return result;
    } catch (e) {
      _input = 'Error';
      return 'Error';
    }
  }
}
