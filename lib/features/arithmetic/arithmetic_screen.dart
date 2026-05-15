import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../common/calculator_layout.dart';
// import '../../core/ads/ad_manager.dart';

import '../../core/constants/solve_mode.dart';
import '../../core/providers/solve_mode_provider.dart';

import '../../core/engines/arithmetic_predict_engine.dart';

import '../solution/solution_screen.dart';
import '../../core/visualization/arithmetic_visualization.dart';

class ArithmeticScreen extends StatefulWidget {
  const ArithmeticScreen({super.key});

  @override
  State<ArithmeticScreen> createState() =>
      _ArithmeticScreenState();
}

class _ArithmeticScreenState extends State<ArithmeticScreen> {
  final TextEditingController _controller =
  TextEditingController();

  String result = "";
  List<String> steps = [];
  bool justCalculated = false;

  // ✅ Store original expression
  String currentExpression = "";

  void calculate() {

    // ================= PREDICT MODE =================

    if (solveModeNotifier.value == SolveMode.predict) {

      try {

        String input = _controller.text;

        if (input.trim().isEmpty) {
          throw Exception();
        }

        final session =
        ArithmeticPredictEngine
            .generateSession(input);

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SolutionScreen(
              session: session,
            ),
          ),
        );

        return;

      } catch (e) {

        setState(() {
          result = "Invalid Input";
          steps = ["Please enter a valid expression"];
        });

        return;
      }
    }

    // ================= QUICK MODE =================

    try {

      String input = _controller.text;

      // ✅ Save original expression
      currentExpression = input;

      List<String> generatedSteps =
      _generateSteps(input);

      double finalValue =
      _solveBasic(
        input.replaceAll(' ', ''),
        [],
      );

      String finalResult =
      finalValue.toString();

      setState(() {

        result = finalResult;

        steps = generatedSteps;

        _controller.text = finalResult;

        justCalculated = true;
      });

    } catch (e) {

      setState(() {

        result = "Invalid Input";

        steps = [
          "Please enter a valid expression",
        ];
      });

    } finally {

      // AdManager.showAdIfNeeded();
    }
  }

  void clear() {
    setState(() {
      _controller.clear();
      result = "";
      steps = [];
      justCalculated = false;
      currentExpression = "";
    });
  }

  void _onButtonPressed(String value) {
    setState(() {

      if (value == "C") {

        clear();

      } else if (value == "⌫") {

        if (_controller.text.isNotEmpty) {

          _controller.text =
              _controller.text.substring(
                0,
                _controller.text.length - 1,
              );
        }

      } else if (value == "=") {

        calculate();

      } else {

        // ✅ Count only digits
        int digitCount =
            _controller.text
                .replaceAll(
              RegExp(r'[^0-9]'),
              '',
            )
                .length;

        // ✅ Check if new input is digit
        bool isDigit =
        RegExp(r'[0-9]')
            .hasMatch(value);

        if (isDigit &&
            digitCount >= 12) {
          return;
        }

        if (justCalculated) {

          _controller.text = value;
          justCalculated = false;

          result = "";
          steps = [];

        } else {

          _controller.text += value;
        }
      }
    });
  }

  Widget _buildButton(String text) {

    final color =
        Theme.of(context)
            .colorScheme
            .primary;

    final isDark =
        Theme.of(context)
            .brightness ==
            Brightness.dark;

    Color bgColor =
        Theme.of(context)
            .cardColor;

    Color textColor =
    isDark
        ? Colors.white
        : Colors.black;

    if (text == "C") {

      bgColor = Colors.red;
      textColor = Colors.white;

    } else if (text == "=") {

      bgColor = Colors.orange;
      textColor = Colors.white;

    } else if (
    ["+", "-", "*", "/", "%"]
        .contains(text)) {

      bgColor = color;
      textColor = Colors.white;
    }

    return Material(
      color: Colors.transparent,

      child: InkWell(
        borderRadius:
        BorderRadius.circular(14),

        onTap: () {

          HapticFeedback.lightImpact();

          _onButtonPressed(text);
        },

        child: Ink(
          decoration: BoxDecoration(
            color: bgColor,

            borderRadius:
            BorderRadius.circular(14),

            border:
            ![
              "+",
              "-",
              "*",
              "/",
              "%",
              "=",
              "C"
            ].contains(text)

                ? Border.all(
              color: isDark
                  ? Colors.grey.shade700
                  : Colors.grey.shade300,

              width: 0.8,
            )

                : null,
          ),

          child: Center(
            child: Text(
              text,

              style: TextStyle(
                fontSize: 20,
                fontWeight:
                FontWeight.bold,

                color: textColor,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCalculatorButtons() {

    final buttons = [
      "C", "⌫", "%", "/",
      "7", "8", "9", "*",
      "4", "5", "6", "-",
      "1", "2", "3", "+",
    ];

    final buttonHeight =
        (MediaQuery.of(context)
            .size
            .width - 30) / 4 / 1.1;

    return Column(
      children: [

        const SizedBox(height: 8),

        GridView.builder(
          padding: EdgeInsets.zero,

          shrinkWrap: true,

          physics:
          const NeverScrollableScrollPhysics(),

          itemCount: buttons.length,

          gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,

            crossAxisSpacing: 10,
            mainAxisSpacing: 10,

            childAspectRatio: 1.1,
          ),

          itemBuilder: (context, index) {

            return _buildButton(
              buttons[index],
            );
          },
        ),

        const SizedBox(height: 8),

        // LAST ROW
        Row(
          children: [

            // 0 BUTTON
            Expanded(
              flex: 2,

              child: SizedBox(
                height: buttonHeight,

                child: _buildButton("0"),
              ),
            ),

            const SizedBox(width: 10),

            // . BUTTON
            Expanded(
              child: SizedBox(
                height: buttonHeight,

                child: _buildButton("."),
              ),
            ),

            const SizedBox(width: 10),

            // = BUTTON
            Expanded(
              child: SizedBox(
                height: buttonHeight,

                child: _buildButton("="),
              ),
            ),
          ],
        ),

        const SizedBox(height: 6),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {

    return CalculatorLayout(

      title: "Arithmetic",

      showButtons: false,

      inputSection: Column(
        children: [

          // DISPLAY
          Container(
            width: double.infinity,

            padding:
            const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 18,
            ),

            decoration: BoxDecoration(
              color:
              Theme.of(context).cardColor,

              borderRadius:
              BorderRadius.circular(14),

              border: Border.all(
                color:
                Theme.of(context)
                    .brightness ==
                    Brightness.dark

                    ? Colors.grey.shade700
                    : Colors.grey.shade300,

                width: 1,
              ),
            ),

            child: SingleChildScrollView(
              scrollDirection:
              Axis.horizontal,

              reverse: true,

              child: Text(
                _controller.text.isEmpty
                    ? "0"
                    : _controller.text,

                style: const TextStyle(
                  fontSize: 30,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 2),

          _buildCalculatorButtons(),

          // ✅ VISUALIZATION
          if (solveModeNotifier.value ==
              SolveMode.quick &&
              result.isNotEmpty &&
              result != "Invalid Input")

            ArithmeticVisualization(
              expression: currentExpression,

              operationSteps: steps
                  .where(
                    (s) => !s.startsWith('='),
              )
                  .toList(),

              finalAnswer: result,
            ),
        ],
      ),

      result: result,

      steps: steps,

      onCalculate: calculate,

      onClear: clear,
    );
  }

  // ================= LOGIC =================

  List<String> _generateSteps(
      String expression,
      ) {

    List<String> steps = [];

    String exp =
    expression.replaceAll(' ', '');

    exp = exp
        .replaceAll('×', '*')
        .replaceAll('÷', '/');

    steps.add(_format(exp));

    _solveBasic(exp, steps);

    return steps;
  }

  double _solveBasic(
      String exp,
      List<String> steps,
      ) {

    RegExp md =
    RegExp(
      r'(-?\d+\.?\d*)([\*\/%])(-?\d+\.?\d*)',
    );

    while (md.hasMatch(exp)) {

      var match =
      md.firstMatch(exp)!;

      double a =
      double.parse(match.group(1)!);

      String op =
      match.group(2)!;

      double b =
      double.parse(match.group(3)!);

      double res;

      if (op == '*') {

        res = a * b;

      } else if (op == '/') {

        res = a / b;

      } else {

        res = a % b;
      }

      steps.add(
        "${op == '*'
            ? 'Multiply'
            : op == '/'
            ? 'Divide'
            : 'Modulo'} "
            "$a ${_format(op)} $b = $res",
      );

      exp = exp.replaceFirst(
        match.group(0)!,
        res.toString(),
      );

      steps.add(
        "= ${_format(exp)}",
      );
    }

    RegExp as =
    RegExp(
      r'(-?\d+\.?\d*)([\+\-])(-?\d+\.?\d*)',
    );

    while (as.hasMatch(exp)) {

      var match =
      as.firstMatch(exp)!;

      double a =
      double.parse(match.group(1)!);

      String op =
      match.group(2)!;

      double b =
      double.parse(match.group(3)!);

      double res =
      op == '+'
          ? a + b
          : a - b;

      steps.add(
        "${op == '+'
            ? 'Add'
            : 'Subtract'} "
            "$a ${_format(op)} $b = $res",
      );

      exp = exp.replaceFirst(
        match.group(0)!,
        res.toString(),
      );

      steps.add(
        "= ${_format(exp)}",
      );
    }

    return double.parse(exp);
  }

  String _format(String exp) {

    return exp
        .replaceAll('*', ' × ')
        .replaceAll('/', ' ÷ ')
        .replaceAll('+', ' + ')
        .replaceAll('-', ' - ')
        .replaceAll(
      RegExp(r'\s+'),
      ' ',
    )
        .trim();
  }
}