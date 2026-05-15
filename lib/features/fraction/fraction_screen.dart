import 'package:flutter/material.dart';

import '../../common/calculator_layout.dart';
import '../../common/input_field.dart';

import '../../core/constants/solve_mode.dart';
import '../../core/providers/solve_mode_provider.dart';

import '../../core/engines/fraction_predict_engine.dart';

import '../solution/solution_screen.dart';
import '../../core/visualization/fraction_visualization.dart';

class FractionScreen extends StatefulWidget {
  const FractionScreen({super.key});

  @override
  State<FractionScreen> createState() => _FractionScreenState();
}

class _FractionScreenState extends State<FractionScreen> {

  final TextEditingController _numController =
  TextEditingController();

  final TextEditingController _denController =
  TextEditingController();

  String result = "";

  List<String> steps = [];

  int _visualNumerator = 0;

  int _visualDenominator = 1;

  void calculate() {

    // =========================
    // PREDICT MODE
    // =========================

    if (solveModeNotifier.value ==
        SolveMode.predict) {

      try {

        int num =
        int.parse(_numController.text);

        int den =
        int.parse(_denController.text);

        if (den == 0) {
          throw Exception();
        }

        final session =
        FractionPredictEngine
            .generateSession(num, den);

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
            "Enter valid fraction"
          ];
        });

        return;
      }
    }

    // =========================
    // QUICK MODE
    // =========================

    try {

      int num;

      int den;

      // =========================
      // MIXED FRACTION SUPPORT
      // =========================

      if (_numController.text.contains(" ")) {

        List<String> parts =
        _numController.text.split(" ");

        int whole =
        int.parse(parts[0]);

        List<String> fraction =
        parts[1].split("/");

        int n =
        int.parse(fraction[0]);

        int d =
        int.parse(fraction[1]);

        num = (whole * d) + n;

        den = d;

      } else {

        num =
            int.parse(_numController.text);

        den =
            int.parse(_denController.text);
      }

      if (den == 0) {
        throw Exception();
      }

      int gcd =
      _gcd(num.abs(), den.abs());

      int simplifiedNum =
          num ~/ gcd;

      int simplifiedDen =
          den ~/ gcd;

      setState(() {

        _visualNumerator =
            simplifiedNum.abs();

        _visualDenominator =
            simplifiedDen.abs();

        result =
        "Simplified Fraction = "
            "$simplifiedNum / $simplifiedDen";

        steps = [

          "Step-by-Step Simplification",

          "1. Find the Greatest Common Divisor (GCD)",

          "The GCD of $num and $den is $gcd",

          "GCD($num, $den) = $gcd",

          "2. Divide Numerator and Denominator by GCD",

          "Divide both the numerator and denominator by $gcd to simplify the fraction",

          "$num ÷ $gcd = $simplifiedNum",

          "$den ÷ $gcd = $simplifiedDen",

          "3. Simplified Fraction",

          "The fraction $num/$den simplifies to $simplifiedNum/$simplifiedDen",

          "$num/$den = $simplifiedNum/$simplifiedDen",
        ];
      });

    } catch (e) {

      setState(() {

        result = "Invalid Input";

        steps = [
          "Enter valid fraction "
              "(e.g., 12/18 or 1 1/2)"
        ];

        _visualNumerator = 0;

        _visualDenominator = 1;
      });
    }
  }

  void clear() {

    _numController.clear();

    _denController.clear();

    setState(() {

      result = "";

      steps = [];

      _visualNumerator = 0;

      _visualDenominator = 1;
    });
  }

  // =========================
  // GCD
  // =========================

  int _gcd(int a, int b) {

    while (b != 0) {

      int temp = b;

      b = a % b;

      a = temp;
    }

    return a;
  }

  @override
  Widget build(BuildContext context) {

    return CalculatorLayout(

      title: "Fraction",

      showButtons: true,

      inputSection: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          const Text(

            "Numerator",

            style: TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 6),

          InputField(
            controller: _numController,
            hint: "e.g., 12",
          ),

          const SizedBox(height: 16),

          const Text(

            "Denominator",

            style: TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 6),

          InputField(
            controller: _denController,
            hint: "e.g., 18",
          ),

          const SizedBox(height: 18),

          // =========================
          // VISUALIZATION
          // =========================

          if (solveModeNotifier.value ==
              SolveMode.quick &&
              result.isNotEmpty &&
              result != "Invalid Input")

            if (_visualDenominator <= 50)

              FractionVisualization(

                numerator:
                _visualNumerator,

                denominator:
                _visualDenominator,
              )

            else

              Container(

                width: double.infinity,

                margin:
                const EdgeInsets.only(
                  top: 14,
                ),

                padding:
                const EdgeInsets.all(16),

                decoration: BoxDecoration(

                  color: Theme.of(context)
                      .colorScheme
                      .surfaceContainerHighest
                      .withValues(
                    alpha: 0.35,
                  ),

                  borderRadius:
                  BorderRadius.circular(18),
                ),

                child: Column(

                  children: [

                    const Icon(
                      Icons.pie_chart,
                      size: 46,
                      color: Colors.orange,
                    ),

                    const SizedBox(height: 12),

                    Text(

                      "Visualization unavailable for large denominators",

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        color:
                        Colors.grey.shade700,

                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),
                  ],
                ),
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