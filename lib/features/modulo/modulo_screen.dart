import 'package:flutter/material.dart';

import '../../common/calculator_layout.dart';
import '../../common/input_field.dart';

import '../../core/constants/solve_mode.dart';
import '../../core/providers/solve_mode_provider.dart';

import '../../core/engines/modulo_predict_engine.dart';

import '../solution/solution_screen.dart';

import '../../core/visualization/modulo_visualization.dart';

class ModuloScreen extends StatefulWidget {
  const ModuloScreen({super.key});

  @override
  State<ModuloScreen> createState() =>
      _ModuloScreenState();
}

class _ModuloScreenState
    extends State<ModuloScreen> {

  final TextEditingController
  _dividendController =
  TextEditingController();

  final TextEditingController
  _divisorController =
  TextEditingController();

  String result = "";

  List<String> steps = [];

  // ================= VISUALIZATION =================

  int? _visualDividend;

  int? _visualDivisor;

  int? _visualQuotient;

  int? _visualRemainder;

  void calculate() {

    // ================ PREDICT MODE ================

    if (solveModeNotifier.value ==
        SolveMode.predict) {

      try {

        int dividend =
        int.parse(
            _dividendController.text);

        int divisor =
        int.parse(
            _divisorController.text);

        if (divisor == 0) {
          throw Exception();
        }

        final session =
        ModuloPredictEngine
            .generateSession(
          dividend,
          divisor,
        );

        Navigator.push(

          context,

          MaterialPageRoute(

            builder: (_) =>
                SolutionScreen(
                  session: session,
                ),
          ),
        );

        return;

      } catch (e) {

        setState(() {

          result = "Invalid Input";

          steps = [
            "Enter valid integers (divisor ≠ 0)"
          ];

          _visualDividend = null;

          _visualDivisor = null;

          _visualQuotient = null;

          _visualRemainder = null;
        });

        return;
      }
    }

    // ================ QUICK MODE ================

    try {

      int dividend =
      int.parse(
          _dividendController.text);

      int divisor =
      int.parse(
          _divisorController.text);

      if (divisor == 0) {

        throw Exception(
            "Division by zero");
      }

      int quotient =
          dividend ~/ divisor;

      int remainder =
          dividend % divisor;

      setState(() {

        // ================= VISUAL DATA =================

        _visualDividend = dividend;

        _visualDivisor = divisor;

        _visualQuotient = quotient;

        _visualRemainder = remainder;

        result =
        "$dividend mod $divisor = "
            "$remainder";

        steps = [

          "Step-by-Step Calculation",

          "1. Divide the dividend by the divisor",

          "We start by dividing "
              "$dividend by $divisor.",

          "$dividend ÷ $divisor = "
              "${(dividend / divisor).toStringAsFixed(2)}",

          "2. Find the integer quotient",

          "Integer quotient = $quotient",

          "3. Multiply divisor and quotient",

          "$divisor × $quotient = "
              "${divisor * quotient}",

          "4. Find the remainder",

          "$dividend - "
              "${divisor * quotient} = "
              "$remainder",

          "5. Final Result",

          "$dividend mod $divisor = "
              "$remainder",
        ];
      });

    } catch (e) {

      setState(() {

        result = "Invalid Input";

        steps = [
          "Enter valid integers (divisor ≠ 0)"
        ];

        _visualDividend = null;

        _visualDivisor = null;

        _visualQuotient = null;

        _visualRemainder = null;
      });
    }
  }

  void clear() {

    _dividendController.clear();

    _divisorController.clear();

    setState(() {

      result = "";

      steps = [];

      _visualDividend = null;

      _visualDivisor = null;

      _visualQuotient = null;

      _visualRemainder = null;
    });
  }

  @override
  Widget build(BuildContext context) {

    return CalculatorLayout(

      title: "Modulo",

      showButtons: true,

      inputSection: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          const Text(

            "Dividend",

            style: TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 6),

          InputField(

            controller:
            _dividendController,

            hint: "e.g., 17",
          ),

          const SizedBox(height: 16),

          const Text(

            "Divisor",

            style: TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 6),

          InputField(

            controller:
            _divisorController,

            hint: "e.g., 5",
          ),

          // ================= VISUALIZATION =================

          if (solveModeNotifier.value ==
              SolveMode.quick &&
              _visualDividend != null &&
              _visualDivisor != null &&
              _visualQuotient != null &&
              _visualRemainder != null)

            ModuloVisualization(

              dividend: _visualDividend!,

              divisor: _visualDivisor!,

              quotient: _visualQuotient!,

              remainder: _visualRemainder!,
            ),
        ],
      ),

      result: result,

      steps: steps,

      onCalculate: calculate,

      onClear: clear,
    );
  }
}