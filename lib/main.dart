import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _display = '0';
  String _expression = '';
  double _firstOperand = 0;
  String _operator = '';
  bool _shouldResetDisplay = false;

  void _onButton(String value) {
    setState(() {
      if (value == 'C') {
        _clear();
      } else if (value == '⌫') {
        _backspace();
      } else if (value == '%') {
        _percentage();
      } else if (['+', '-', '×', '÷'].contains(value)) {
        _setOperator(value);
      } else if (value == '=') {
        _calculate();
      } else if (value == '+/-') {
        _toggleSign();
      } else {
        _inputNumber(value);
      }
    });
  }

  void _clear() {
    _display = '0';
    _expression = '';
    _firstOperand = 0;
    _operator = '';
    _shouldResetDisplay = false;
  }

  void _backspace() {
    if (_display.length > 1) {
      _display = _display.substring(0, _display.length - 1);
    } else {
      _display = '0';
    }
  }

  void _percentage() {
    final value = double.tryParse(_display) ?? 0;
    _display = _formatResult(value / 100);
  }

  void _toggleSign() {
    final value = double.tryParse(_display) ?? 0;
    _display = _formatResult(value * -1);
  }

  void _setOperator(String op) {
    _firstOperand = double.tryParse(_display) ?? 0;
    _operator = op;
    _expression = '$_display $op';
    _shouldResetDisplay = true;
  }

  void _inputNumber(String value) {
    if (_shouldResetDisplay) {
      _display = value == '.' ? '0.' : value;
      _shouldResetDisplay = false;
    } else {
      if (value == '.' && _display.contains('.')) return;
      if (_display == '0' && value != '.') {
        _display = value;
      } else {
        if (_display.length >= 12) return;
        _display = _display + value;
      }
    }
  }

  void _calculate() {
    if (_operator.isEmpty) return;

    final secondOperand = double.tryParse(_display) ?? 0;
    double result = 0;

    switch (_operator) {
      case '+':
        result = _firstOperand + secondOperand;
      case '-':
        result = _firstOperand - secondOperand;
      case '×':
        result = _firstOperand * secondOperand;
      case '÷':
        if (secondOperand == 0) {
          _display = 'Error';
          _expression = '';
          _operator = '';
          return;
        }
        result = _firstOperand / secondOperand;
    }

    _expression = '$_expression $_display =';
    _display = _formatResult(result);
    _operator = '';
    _shouldResetDisplay = true;
  }

  String _formatResult(double value) {
    if (value == value.truncateToDouble()) {
      return value.toInt().toString();
    }
    String formatted = value.toStringAsFixed(8);
    formatted = formatted.replaceAll(RegExp(r'0+$'), '');
    formatted = formatted.replaceAll(RegExp(r'\.$'), '');
    return formatted;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1E),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      _expression,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 20,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        _display,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 72,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  _buildRow(['C', '+/-', '%', '÷']),
                  const SizedBox(height: 10),
                  _buildRow(['7', '8', '9', '×']),
                  const SizedBox(height: 10),
                  _buildRow(['4', '5', '6', '-']),
                  const SizedBox(height: 10),
                  _buildRow(['1', '2', '3', '+']),
                  const SizedBox(height: 10),
                  _buildLastRow(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(List<String> buttons) {
    return Row(
      children: buttons.asMap().entries.map((entry) {
        final value = entry.value;
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: _buildButton(value),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildLastRow() {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: _buildButton('0', wide: true),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: _buildButton('⌫'),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: _buildButton('='),
          ),
        ),
      ],
    );
  }

  Widget _buildButton(String label, {bool wide = false}) {
    Color bgColor;
    Color textColor = Colors.white;

    if (['C', '+/-', '%'].contains(label)) {
      bgColor = const Color(0xFFA5A5A5);
      textColor = Colors.black;
    } else if (['÷', '×', '-', '+', '='].contains(label)) {
      bgColor = const Color(0xFFFF9F0A);
    } else if (label == '⌫') {
      bgColor = const Color(0xFF3A3A3C);
    } else {
      bgColor = const Color(0xFF3A3A3C);
    }

    return SizedBox(
      height: 80,
      child: ElevatedButton(
        onPressed: () => _onButton(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          foregroundColor: textColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(wide ? 40 : 40),
          ),
          elevation: 0,
          padding: EdgeInsets.zero,
        ),
        child: Align(
          alignment: wide ? Alignment.centerLeft : Alignment.center,
          child: Padding(
            padding: wide ? const EdgeInsets.only(left: 28) : EdgeInsets.zero,
            child: Text(
              label,
              style: TextStyle(
                fontSize: label == '⌫' ? 22 : 28,
                fontWeight: FontWeight.w500,
                color: textColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
