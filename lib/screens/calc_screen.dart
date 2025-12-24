import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:micky_calc/view%20components/about_button.dart';
import '../utlils/app_colors.dart';
import '../utlils/theme_manager.dart';
import '../view components/frosted_calc_button.dart';

class CalculatorScreen extends StatefulWidget {
  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _expression = ""; // What user types (e.g. "2+3*4")
  String _result = "";     // Final result after pressing "="

  /// -----------------------------
  /// ADD BUTTON INPUT
  /// -----------------------------
  /// -----------------------------
  /// HANDLE BUTTON PRESSES
  /// -----------------------------
  /// -----------------------------
  /// HANDLE BUTTON PRESSES (SMART)
  /// -----------------------------
  void _onButtonPressed(String value) {
    setState(() {
      // Map pretty operators to Dart-friendly ones
      if (value == "×") value = "*";
      if (value == "÷") value = "/";

      // Clear everything
      if (value == "C") {
        _expression = "";
        _result = "";
        return;
      }

      // Backspace: remove last character
      if (value == "⌫") {
        if (_expression.isNotEmpty) {
          _expression = _expression.substring(0, _expression.length - 1);
        }
        return;
      }

      // "=" pressed: finalize
      if (value == "=") {
        try {
          _result = _evaluateExpression(_expression).toString();
        } catch (e) {
          _result = "😑 Seriously";
        }
        return;
      }

      // ✅ Smart input rules
      if (_isOperator(value)) {
        // Rule 1: Cannot start with * or /
        if (_expression.isEmpty && (value == "*" || value == "/")) {
          return; // ignore invalid input
        }

        // Rule 2: Prevent double operators like "++", "+*", etc.
        if (_expression.isNotEmpty && _isOperator(_expression.characters.last)) {
          // Special case: allow "--" (which means negative number)
          if (!(_expression.endsWith("-") && value == "-")) {
            return; // ignore invalid operator sequence
          }
        }
      }

      // Append pressed value
      _expression += value;

      // ✅ Live evaluation only if expression is valid
      if (_expression.isNotEmpty &&
          !_expression.endsWith('+') &&
          !_expression.endsWith('-') &&
          !_expression.endsWith('*') &&
          !_expression.endsWith('/')) {
        try {
          double res = _evaluateExpression(_expression);

          // Format result
          if (res == res.toInt()) {
            _result = res.toInt().toString();
          } else {
            _result = res.toString();
          }
        } catch (e) {
          _result = "";
        }
      } else {
        _result = "";
      }
    });
  }

  /// Helper: checks if a string is an operator
  bool _isOperator(String s) {
    return s == "+" || s == "-" || s == "*" || s == "/";
  }

  /// -----------------------------
  /// EVALUATE EXPRESSION
  /// -----------------------------
  /// This is where operator precedence happens:
  ///   - Multiplication (*) and Division (/) first
  ///   - Then Addition (+) and Subtraction (-)
  ///
  /// Example:
  ///   "2+3*4"  →  "2+(3*4)" → 14
  double _evaluateExpression(String expr) {
    List<String> tokens = _tokenize(expr);

    // Step 1: Handle * and /
    List<String> newTokens = [];
    for (int i = 0; i < tokens.length; i++) {
      String token = tokens[i];
      if (token == "*" || token == "/") {
        double left = double.parse(newTokens.removeLast());
        double right = double.parse(tokens[++i]); // next number
        double res = (token == "*") ? left * right : left / right;
        newTokens.add(res.toString());
      } else {
        newTokens.add(token);
      }
    }

    // Step 2: Handle + and -
    double result = double.parse(newTokens[0]);
    for (int i = 1; i < newTokens.length; i += 2) {
      String op = newTokens[i];
      double right = double.parse(newTokens[i + 1]);
      if (op == "+") {result += right;}
      else if (op == "-") {result -= right;}
    }

    return result;
  }


  /// -----------------------------
  /// TOKENIZER
  /// -----------------------------
  /// Splits an expression into tokens (numbers + operators).
  /// Handles negative numbers like:
  ///   - "-8*2"   → ["-8", "*", "2"]
  ///   - "10*-2"  → ["10", "*", "-2"]
  ///   - "5--3"   → ["5", "-", "-3"]
  List<String> _tokenize(String expr) {
    List<String> tokens = [];
    String buffer = "";

    for (int i = 0; i < expr.length; i++) {
      String char = expr[i];

      if (_isOperator(char)) {
        // Case: minus sign is part of a negative number
        if (char == "-" && (i == 0 || _isOperator(expr[i - 1]))) {
          buffer = "-"; // start building a negative number
        }
        // if positive sign is present
        else if(char == "+" && (i == 0 || _isOperator(expr[i - 1]))){
          buffer = "+"; // start building a positive number
        } else {
          // push current buffer if it’s a number
          if (buffer.isNotEmpty) {
            tokens.add(buffer);
            buffer = "";
          }
          // push operator itself
          tokens.add(char);
        }
      } else {
        buffer += char; // build number (can include decimals)
      }
    }

    // Add last buffered number
    if (buffer.isNotEmpty) {
      tokens.add(buffer);
    }

    return tokens;
  }

  /// -----------------------------
  /// BUILD CALCULATOR UI
  /// -----------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Instead of plain black, we'll use a Stack to layer
      body: Stack(
        children: [
          // -----------------------------
          // BACKGROUND IMAGE OR GRADIENT
          // -----------------------------
          Container(
            decoration: BoxDecoration(
              gradient: AppColors.bgGradient,
            ),
          ),

          // -----------------------------
          // FROSTED GLASS LAYER
          // -----------------------------
          // This adds a blur on top of the background
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 25, sigmaY: 25),
            child: Container(
              color: Colors.black.withValues(alpha: 0.3), // transparent dark overlay
            ),
          ),

          // -----------------------------
          // MAIN CALCULATOR CONTENT
          // -----------------------------
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: SafeArea(
              child: Column(
                children: [
                  // Inside build():
                  // Replace your Row with this
                  Row(
                    children: [
                      Expanded(
                        child: AnimatedBuilder(
                          animation: ThemeManager.instance,
                          builder: (context, _) {
                            return Padding(
                              padding: const EdgeInsets.only(left: 10,right: 10),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [

                                  AboutButton(),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Icon(
                                        ThemeManager.instance.isDarkMode
                                            ? Icons.dark_mode
                                            : Icons.light_mode,
                                        color: AppColors.expressionText,
                                      ),
                                      Switch(
                                        value: ThemeManager.instance.isDarkMode,
                                        onChanged: (_) => ThemeManager.instance.toggleTheme(),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  // Display (input + result)
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(20),
                      alignment: Alignment.bottomRight,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            _expression,
                            style: TextStyle(fontSize: 32, color: Colors.white70),
                          ),
                          SizedBox(height: 10),
                          Text(
                            _result,
                            style: TextStyle(fontSize: 48, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Buttons
                  _buildButtonGrid(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// -----------------------------
  /// BUTTON GRID
  /// -----------------------------
  Widget _buildButtonGrid() {
    final buttons = [
      ["C", "⌫", "÷", "×"],
      ["7", "8", "9", "-"],
      ["4", "5", "6", "+"],
      ["1", "2", "3", "."],
      ["0", "="],
    ];

    return Column(
      children: buttons.map((row) {
        return Row(
          children: row.map((text) {
            if (text.isEmpty) return Expanded(child: Container());

            // Special case: backspace
            if (text == "⌫") {
              return Expanded(
                child: FrostedCalcButton(
                  icon: Icons.backspace,
                  onTap: () => _onButtonPressed("⌫"),
                ),
              );
            }

            // Special case: equals (you could use icon instead)
            if (text == "=") {
              return Expanded(
                child: FrostedCalcButton(
                  // If you prefer Samsung style:
                  icon: Icons.check,
                  onTap: () => _onButtonPressed("="),
                ),
              );
            }

            // Special case : 0 (width : 70)
            if (text == "0") {
              return FrostedCalcButton(
                label: "0",
                width: 70,
                // If you prefer Samsung style:
                // icon: Icons.check,
                onTap: () => _onButtonPressed("0"),
              );
            }

            // Default case: normal label
            return Expanded(
              child: FrostedCalcButton(
                label: text,
                onTap: () => _onButtonPressed(text),
              ),
            );
          }).toList(),
        );
      }).toList(),
    );
  }
}