import 'package:flutter/material.dart';

import '../../common/calculator_layout.dart';
import '../../common/input_field.dart';

import '../../core/constants/solve_mode.dart';
import '../../core/providers/solve_mode_provider.dart';

import '../../core/engines/prime_factor_predict_engine.dart';

import '../solution/solution_screen.dart';

import '../../core/visualization/prime_factor_visualization.dart';

class PrimeFactorScreen extends StatefulWidget {
  const PrimeFactorScreen({super.key});

  @override
  State<PrimeFactorScreen> createState() =>
      _PrimeFactorScreenState();
}

class _PrimeFactorScreenState
    extends State<PrimeFactorScreen> {

  final TextEditingController _controller =
  TextEditingController();

  String result = "";

  List<String> steps = [];

  // ================= VISUALIZATION =================

  int? _visualNumber;

  List<int> _visualFactors = [];

  void calculate() {

    // ================= PREDICT MODE =================

    if (solveModeNotifier.value ==
        SolveMode.predict) {

      try {

        int number =
        int.parse(_controller.text);

        final session =
        PrimeFactorPredictEngine
            .generateSession(number);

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
            "Enter an integer (2 - 10,000,000)"
          ];

          _visualNumber = null;

          _visualFactors = [];
        });

        return;
      }
    }

    // ================= QUICK MODE =================

    try {

      int number =
      int.parse(_controller.text);

      if (number <= 1 ||
          number > 10000000) {

        throw Exception("Invalid number");
      }

      int n = number;

      int divisor = 2;

      List<int> factors = [];

      List<String> localSteps = [];

      List<String> treeSteps = [];

      localSteps.add(
          "Step-by-Step Prime Factorization");

      treeSteps.add("$number");

      int step = 1;

      while (n > 1) {

        if (n % divisor == 0) {

          factors.add(divisor);

          int next = n ~/ divisor;

          localSteps.add(
              "$step. $n ÷ $divisor = $next");

          treeSteps.add(
              "$n = $divisor × $next");

          n = next;

          step++;

        } else {

          divisor++;
        }
      }

      // ================= EXPONENT FORM =================

      Map<int, int> freq = {};

      for (var f in factors) {

        freq[f] = (freq[f] ?? 0) + 1;
      }

      String exponentForm =
      freq.entries.map((e) {

        return e.value == 1

            ? "${e.key}"

            : "${e.key}^${e.value}";

      }).join(" × ");

      String normalForm =
      factors.join(" × ");

      setState(() {

        // ================= VISUAL =================

        _visualNumber = number;

        _visualFactors = factors;

        result =
        "Prime Factorization of $number\n"
            "= $normalForm\n"
            "= $exponentForm";

        steps = [

          ...localSteps,

          "Factor Tree Representation",

          ...treeSteps,

          "Final Answer",

          "$number = $exponentForm",
        ];
      });

    } catch (e) {

      setState(() {

        result = "Invalid Input";

        steps = [
          "Enter an integer (2 - 10,000,000)"
        ];

        _visualNumber = null;

        _visualFactors = [];
      });
    }
  }

  void clear() {

    _controller.clear();

    setState(() {

      result = "";

      steps = [];

      _visualNumber = null;

      _visualFactors = [];
    });
  }

  @override
  Widget build(BuildContext context) {

    return CalculatorLayout(

      title: "Prime Factor",

      showButtons: true,

      inputSection: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          const Text(

            "Enter a number",

            style: TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 6),

          InputField(

            controller: _controller,

            hint: "e.g., 60",
          ),

          // ================= VISUALIZATION =================

          if (solveModeNotifier.value ==
              SolveMode.quick &&
              _visualNumber != null &&
              _visualFactors.isNotEmpty)

            PrimeFactorVisualization(

              number: _visualNumber!,

              factors: _visualFactors,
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