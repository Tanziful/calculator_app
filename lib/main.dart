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
  // এই variables গুলো calculator এর memory
  String _display = '0';        // screen এ যা দেখাবে
  String _firstNumber = '';     // প্রথম সংখ্যা
  String _operator = '';        // +, -, ×, ÷
  bool _newNumber = false;      // নতুন সংখ্যা শুরু হবে কিনা

  // Button press হলে এই function চলে
  void _onButtonPressed(String value) {
    setState(() {
      if (value == 'C') {
        // সব clear করো
        _display = '0';
        _firstNumber = '';
        _operator = '';
        _newNumber = false;

      } else if (value == '+' || value == '-' ||
                 value == '×' || value == '÷') {
        // operator চাপলে
        _firstNumber = _display;
        _operator = value;
        _newNumber = true;

      } else if (value == '=') {
        // result বের করো
        if (_firstNumber.isNotEmpty && _operator.isNotEmpty) {
          double num1 = double.parse(_firstNumber);
          double num2 = double.parse(_display);
          double result = 0;

          if (_operator == '+') result = num1 + num2;
          if (_operator == '-') result = num1 - num2;
          if (_operator == '×') result = num1 * num2;
          if (_operator == '÷') result = num2 != 0 ? num1 / num2 : 0;

          // দশমিক না থাকলে integer দেখাও
          _display = result % 1 == 0
              ? result.toInt().toString()
              : result.toString();

          _firstNumber = '';
          _operator = '';
          _newNumber = false;
        }

      } else if (value == '.') {
        // দশমিক point
        if (!_display.contains('.')) {
          _display = _display + '.';
        }

      } else {
        // সংখ্যা চাপলে
        if (_display == '0' || _newNumber) {
          _display = value;
          _newNumber = false;
        } else {
          _display = _display + value;
        }
      }
    });
  }

  // প্রতিটা button বানানোর function
  Widget _buildButton(String text, Color bgColor, Color textColor) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: ElevatedButton(
          onPressed: () => _onButtonPressed(text),
          style: ElevatedButton.styleFrom(
            backgroundColor: bgColor,
            padding: const EdgeInsets.symmetric(vertical: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1E),
      body: SafeArea(
        child: Column(
          children: [
            // Display screen
            Expanded(
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // operator দেখাও
                    Text(
                      _firstNumber.isNotEmpty
                          ? '$_firstNumber $_operator'
                          : '',
                      style: const TextStyle(
                        fontSize: 20,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // main number দেখাও
                    Text(
                      _display,
                      style: const TextStyle(
                        fontSize: 64,
                        fontWeight: FontWeight.w300,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Buttons
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  // Row 1
                  Row(children: [
                    _buildButton('C', const Color(0xFFA5A5A5), Colors.black),
                    _buildButton('+/-', const Color(0xFFA5A5A5), Colors.black),
                    _buildButton('%', const Color(0xFFA5A5A5), Colors.black),
                    _buildButton('÷', const Color(0xFFFF9F0A), Colors.white),
                  ]),
                  // Row 2
                  Row(children: [
                    _buildButton('7', const Color(0xFF333333), Colors.white),
                    _buildButton('8', const Color(0xFF333333), Colors.white),
                    _buildButton('9', const Color(0xFF333333), Colors.white),
                    _buildButton('×', const Color(0xFFFF9F0A), Colors.white),
                  ]),
                  // Row 3
                  Row(children: [
                    _buildButton('4', const Color(0xFF333333), Colors.white),
                    _buildButton('5', const Color(0xFF333333), Colors.white),
                    _buildButton('6', const Color(0xFF333333), Colors.white),
                    _buildButton('-', const Color(0xFFFF9F0A), Colors.white),
                  ]),
                  // Row 4
                  Row(children: [
                    _buildButton('1', const Color(0xFF333333), Colors.white),
                    _buildButton('2', const Color(0xFF333333), Colors.white),
                    _buildButton('3', const Color(0xFF333333), Colors.white),
                    _buildButton('+', const Color(0xFFFF9F0A), Colors.white),
                  ]),
                  // Row 5
                  Row(children: [
                    _buildButton('0', const Color(0xFF333333), Colors.white),
                    _buildButton('.', const Color(0xFF333333), Colors.white),
                    _buildButton('=', const Color(0xFFFF9F0A), Colors.white),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}