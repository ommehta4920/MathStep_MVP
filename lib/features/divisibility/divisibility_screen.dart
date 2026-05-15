import 'package:flutter/material.dart';

import '../../common/calculator_layout.dart';
import '../../common/input_field.dart';

import '../../core/constants/solve_mode.dart';
import '../../core/providers/solve_mode_provider.dart';

import '../../core/engines/divisibility_predict_engine.dart';

import '../solution/solution_screen.dart';

import '../../core/visualization/divisibility_visualization.dart';

class DivisibilityScreen extends StatefulWidget {
  const DivisibilityScreen({super.key});

  @override
  State<DivisibilityScreen> createState() =>
      _DivisibilityScreenState();
}

class _DivisibilityScreenState
    extends State<DivisibilityScreen> {

  final TextEditingController
  _dividendController = TextEditingController();

  final TextEditingController
  _divisorController = TextEditingController();

  String result = "";

  List<String> steps = [];

  int _visualDividend = 0;

  int _visualDivisor = 1;

  int _visualQuotient = 0;

  int _visualRemainder = 0;

  bool _isDivisible = false;

  void calculate() {

    // ================= PREDICT MODE =================

    if (solveModeNotifier.value ==
        SolveMode.predict) {

      try {

        int dividend =
        int.parse(_dividendController.text);

        int divisor =
        int.parse(_divisorController.text);

        if (divisor == 0) {
          throw Exception();
        }

        final session =
        DivisibilityPredictEngine
            .generateSession(
          dividend,
          divisor,
        );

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

          steps = [
            "Enter valid positive integers"
          ];
        });

        return;
      }
    }

    // ================= NORMAL MODE =================

    try {

      int dividend =
      int.parse(_dividendController.text);

      int divisor =
      int.parse(_divisorController.text);

      if (divisor == 0) {

        throw Exception(
            "Division by zero");
      }

      if (dividend < 0 ||
          divisor < 0) {

        throw Exception(
            "Negative not allowed");
      }

      double division =
          dividend / divisor;

      int quotient =
          dividend ~/ divisor;

      int remainder =
          dividend % divisor;

      bool divisible =
          remainder == 0;

      setState(() {

        _visualDividend =
            dividend;

        _visualDivisor =
            divisor;

        _visualQuotient =
            quotient;

        _visualRemainder =
            remainder;

        _isDivisible =
            divisible;

        if (divisible) {

          // ✅ DIVISIBLE CASE

          result =
          "$dividend is divisible by "
              "$divisor\n"
              "$dividend ÷ $divisor = "
              "$quotient";

          steps = [

            "Step-by-Step Calculation",

            "1. Divide the Numbers",

            "$dividend ÷ $divisor = "
                "$quotient",

            "2. Check the Remainder",

            "Remainder = $remainder",

            "3. Determine Divisibility",

            "Since the remainder is 0, "
                "$dividend is divisible "
                "by $divisor",

            "4. Whole Number Result",

            "The division results in a "
                "whole number "
                "($quotient)",
          ];

        } else {

          // ❌ NOT DIVISIBLE CASE

          result =
          "$dividend is not divisible "
              "by $divisor\n"
              "$dividend ÷ $divisor = "
              "$quotient with remainder "
              "$remainder";

          steps = [

            "Step-by-Step Calculation",

            "1. Divide the Numbers",

            "$dividend ÷ $divisor = "
                "${division.toStringAsFixed(2)}",

            "2. Find the Integer Quotient",

            "Quotient = $quotient",

            "3. Find the Remainder",

            "Remainder = $remainder",

            "4. Determine Divisibility",

            "Since the remainder is "
                "not 0, $dividend is "
                "not divisible by "
                "$divisor",
          ];
        }
      });

    } catch (e) {

      setState(() {

        result = "Invalid Input";

        steps = [
          "Enter valid positive integers "
              "(divisor ≠ 0)"
        ];

        _visualDividend = 0;

        _visualDivisor = 1;

        _visualQuotient = 0;

        _visualRemainder = 0;

        _isDivisible = false;
      });
    }
  }

  void clear() {

    _dividendController.clear();

    _divisorController.clear();

    setState(() {

      result = "";

      steps = [];

      _visualDividend = 0;

      _visualDivisor = 1;

      _visualQuotient = 0;

      _visualRemainder = 0;

      _isDivisible = false;
    });
  }

  Widget _buildVisualization() {

    if (_visualDividend == 0) {
      return const SizedBox.shrink();
    }

    // VERY LARGE VISUAL CASE

    if (_visualQuotient > 60 ||
        _visualRemainder > 60) {

      return Container(

        width: double.infinity,

        margin: const EdgeInsets.only(
          top: 18,
        ),

        padding: const EdgeInsets.all(18),

        decoration: BoxDecoration(

          color: Theme.of(context)
              .colorScheme
              .surfaceContainerHighest
              .withValues(alpha: 0.35),

          borderRadius:
          BorderRadius.circular(20),
        ),

        child: Column(

          children: [

            Icon(
              _isDivisible
                  ? Icons.check_circle
                  : Icons.info,
              size: 48,
              color: _isDivisible
                  ? Colors.green
                  : Colors.orange,
            ),

            const SizedBox(height: 14),

            Text(

              _isDivisible
                  ? "Perfectly divisible"
                  : "Not perfectly divisible",

              style: const TextStyle(
                fontSize: 18,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(

              "$_visualDividend ÷ "
                  "$_visualDivisor = "
                  "$_visualQuotient "
                  "remainder "
                  "$_visualRemainder",

              textAlign: TextAlign.center,

              style: TextStyle(
                color: Colors.grey.shade700,
                fontWeight:
                FontWeight.w600,
              ),
            ),

            const SizedBox(height: 12),

            Text(

              "Detailed block visualization "
                  "hidden for large values",

              textAlign: TextAlign.center,

              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      );
    }

    return DivisibilityVisualization(

      dividend: _visualDividend,

      divisor: _visualDivisor,

      quotient: _visualQuotient,

      remainder: _visualRemainder,

      isDivisible: _isDivisible,
    );
  }

  @override
  Widget build(BuildContext context) {

    return CalculatorLayout(

      title: "Divisibility",

      showButtons: true,

      inputSection: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          const Text(

            "Dividend (Number to check)",

            style: TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 6),

          InputField(

            controller:
            _dividendController,

            hint:
            "Enter number (e.g., 42)",
          ),

          const SizedBox(height: 16),

          const Text(

            "Divisor (Number to divide by)",

            style: TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 6),

          InputField(

            controller:
            _divisorController,

            hint:
            "Enter divisor (e.g., 8)",
          ),

          const SizedBox(height: 18),

          // ================= VISUALIZATION =================

          _buildVisualization(),
        ],
      ),

      result: result,

      steps: steps,

      onCalculate: calculate,

      onClear: clear,
    );
  }
}