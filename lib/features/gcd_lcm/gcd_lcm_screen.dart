import 'package:flutter/material.dart';

import '../../common/calculator_layout.dart';
import '../../common/input_field.dart';

import '../../core/constants/solve_mode.dart';
import '../../core/providers/solve_mode_provider.dart';

import '../solution/solution_screen.dart';

import '../../core/engines/gcd_predict_engine.dart';
import '../../core/engines/lcm_predict_engine.dart';

import '../../core/visualization/gcd_lcm_visualization.dart';

class GcdLcmScreen extends StatefulWidget {
  const GcdLcmScreen({super.key});

  @override
  State<GcdLcmScreen> createState() =>
      _GcdLcmScreenState();
}

class _GcdLcmScreenState
    extends State<GcdLcmScreen> {

  int selectedMode = 0;

  int previousMode = 0;

  final TextEditingController num1 =
  TextEditingController();

  final TextEditingController num2 =
  TextEditingController();

  final TextEditingController num3 =
  TextEditingController();

  String result = "";

  List<String> steps = [];

  // =========================
  // VISUAL DATA
  // =========================

  List<int> _visualNumbers = [];

  int _visualResult = 0;

  void calculate() {

    // =========================
    // PREDICT MODE
    // =========================

    if (solveModeNotifier.value ==
        SolveMode.predict) {

      try {

        final a = int.parse(num1.text);

        final b = int.parse(num2.text);

        final session = selectedMode == 0

            ? GcdPredictEngine
            .generateSession(a, b)

            : LcmPredictEngine
            .generateSession(a, b);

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

          steps = ["Enter valid numbers"];
        });

        return;
      }
    }

    // =========================
    // QUICK MODE
    // =========================

    try {

      List<int> numbers = [

        int.parse(num1.text),

        int.parse(num2.text),

        if (num3.text.isNotEmpty)
          int.parse(num3.text),
      ];

      // =====================
      // CASE: ONLY 2 NUMBERS
      // =====================

      if (numbers.length == 2) {

        int a = numbers[0];

        int b = numbers[1];

        // =====================
        // GCD
        // =====================

        if (selectedMode == 0) {

          int x = a;

          int y = b;

          List<String> localSteps = [];

          int step = 1;

          while (y != 0) {

            int q = x ~/ y;

            int r = x % y;

            localSteps.add(
              "$step. $x ÷ $y = $q remainder $r",
            );

            x = y;

            y = r;

            step++;
          }

          int gcd = x;

          setState(() {

            _visualNumbers = numbers;

            _visualResult = gcd;

            result =
            "GCD($a, $b) = $gcd";

            steps = [

              "GCD Result",

              "GCD($a, $b) = $gcd",

              ...localSteps,
            ];
          });

        }

        // =====================
        // LCM
        // =====================

        else {

          int gcd = _gcd(a, b);

          int product = a * b;

          int lcm =
              product ~/ gcd;

          setState(() {

            _visualNumbers = numbers;

            _visualResult = lcm;

            result =
            "LCM($a, $b) = $lcm";

            steps = [

              "LCM Result",

              "1. Calculate GCD($a, $b) = $gcd",

              "2. Multiply the numbers: $a × $b = $product",

              "3. Divide by GCD: ($a × $b) ÷ $gcd = $lcm",

              "4. Therefore, LCM($a, $b) = $lcm",
            ];
          });
        }

        return;
      }

      // =====================
      // CASE: 3 NUMBERS
      // =====================

      int a = numbers[0];

      int b = numbers[1];

      int c = numbers[2];

      // =====================
      // GCD
      // =====================

      if (selectedMode == 0) {

        List<String> localSteps = [
          "GCD Result"
        ];

        // Step 1

        localSteps.add(
          "1. Take first two numbers",
        );

        localSteps.add(
          "GCD($a, $b)",
        );

        int x = a;

        int y = b;

        while (y != 0) {

          int q = x ~/ y;

          int r = x % y;

          localSteps.add(
            "$x ÷ $y = $q remainder $r",
          );

          x = y;

          y = r;
        }

        int gcd1 = x;

        localSteps.add(
          "GCD($a, $b) = $gcd1",
        );

        // Step 2

        localSteps.add(
          "2. Now take result with third number",
        );

        localSteps.add(
          "GCD($gcd1, $c)",
        );

        x = gcd1;

        y = c;

        while (y != 0) {

          int q = x ~/ y;

          int r = x % y;

          localSteps.add(
            "$x ÷ $y = $q remainder $r",
          );

          x = y;

          y = r;
        }

        int gcd2 = x;

        localSteps.add(
          "GCD($gcd1, $c) = $gcd2",
        );

        localSteps.add(
          "3. Final Answer: $gcd2",
        );

        setState(() {

          _visualNumbers = numbers;

          _visualResult = gcd2;

          result =
          "GCD($a, $b, $c) = $gcd2";

          steps = localSteps;
        });

      }

      // =====================
      // LCM
      // =====================

      else {

        List<String> localSteps = [
          "LCM Result"
        ];

        int gcd1 = _gcd(a, b);

        int lcm1 =
            (a * b) ~/ gcd1;

        localSteps.add(
          "1. Find GCD($a, $b) = $gcd1",
        );

        localSteps.add(
          "2. Calculate LCM($a, $b)",
        );

        localSteps.add(
          "($a × $b) ÷ $gcd1 = $lcm1",
        );

        localSteps.add(
          "3. Now take result with third number",
        );

        localSteps.add(
          "LCM($lcm1, $c)",
        );

        int gcd2 =
        _gcd(lcm1, c);

        int lcm2 =
            (lcm1 * c) ~/ gcd2;

        localSteps.add(
          "4. Find GCD($lcm1, $c) = $gcd2",
        );

        localSteps.add(
          "5. Calculate final LCM",
        );

        localSteps.add(
          "($lcm1 × $c) ÷ $gcd2 = $lcm2",
        );

        localSteps.add(
          "6. Final Answer: $lcm2",
        );

        setState(() {

          _visualNumbers = numbers;

          _visualResult = lcm2;

          result =
          "LCM($a, $b, $c) = $lcm2";

          steps = localSteps;
        });
      }

    } catch (e) {

      setState(() {

        result = "Invalid Input";

        steps = [
          "Enter up to 3 valid numbers"
        ];

        _visualNumbers = [];

        _visualResult = 0;
      });
    }
  }

  void clear() {

    num1.clear();

    num2.clear();

    num3.clear();

    setState(() {

      result = "";

      steps = [];

      _visualNumbers = [];

      _visualResult = 0;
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

  // =========================
  // TOGGLE BUTTON
  // =========================

  Widget _buildToggleButton(
      String text,
      int index,
      ) {

    final isSelected =
        selectedMode == index;

    final theme =
    Theme.of(context);

    return Expanded(

      child: GestureDetector(

        onTap: () {

          setState(() {

            previousMode =
                selectedMode;

            selectedMode = index;

            clear();
          });
        },

        child: AnimatedContainer(

          duration:
          const Duration(
            milliseconds: 300,
          ),

          padding:
          const EdgeInsets.symmetric(
            vertical: 12,
          ),

          decoration: BoxDecoration(

            color: isSelected

                ? theme
                .colorScheme
                .primary

                : Colors.transparent,

            borderRadius:
            BorderRadius.circular(
              12,
            ),
          ),

          child: Center(

            child: Text(

              text,

              style: TextStyle(

                color: isSelected

                    ? theme
                    .colorScheme
                    .onPrimary

                    : theme
                    .colorScheme
                    .onSurface,

                fontWeight:
                FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // =========================
  // INPUT UI
  // =========================

  Widget _buildInput() {

    return Column(

      key: ValueKey(selectedMode),

      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [

        const Text(

          "First Number",

          style: TextStyle(
            fontWeight:
            FontWeight.w600,
          ),
        ),

        const SizedBox(height: 6),

        InputField(
          controller: num1,
          hint: "e.g., 12",
        ),

        const SizedBox(height: 16),

        const Text(

          "Second Number",

          style: TextStyle(
            fontWeight:
            FontWeight.w600,
          ),
        ),

        const SizedBox(height: 6),

        InputField(
          controller: num2,
          hint: "e.g., 18",
        ),

        const SizedBox(height: 16),

        const Text(

          "Third Number (optional)",

          style: TextStyle(
            fontWeight:
            FontWeight.w600,
          ),
        ),

        const SizedBox(height: 6),

        InputField(
          controller: num3,
          hint: "e.g., 24",
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {

    final theme =
    Theme.of(context);

    return CalculatorLayout(

      title: "GCD & LCM",

      showButtons: true,

      inputSection: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          // TABS

          Container(

            decoration: BoxDecoration(

              color:
              theme.colorScheme
                  .surfaceContainerHighest,

              borderRadius:
              BorderRadius.circular(
                12,
              ),
            ),

            child: Row(

              children: [

                _buildToggleButton(
                  "GCD",
                  0,
                ),

                _buildToggleButton(
                  "LCM",
                  1,
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ANIMATION

          AnimatedSwitcher(

            duration:
            const Duration(
              milliseconds: 400,
            ),

            transitionBuilder:
                (child, animation) {

              final isForward =
                  selectedMode >
                      previousMode;

              final offsetAnimation =
              Tween<Offset>(

                begin: Offset(
                  isForward ? 1 : -1,
                  0,
                ),

                end: Offset.zero,

              ).animate(animation);

              return FadeTransition(

                opacity: animation,

                child: SlideTransition(

                  position:
                  offsetAnimation,

                  child: child,
                ),
              );
            },

            child: _buildInput(),
          ),

          // =========================
          // VISUALIZATION
          // =========================

          if (solveModeNotifier.value ==
              SolveMode.quick &&
              _visualNumbers.isNotEmpty &&
              result.isNotEmpty &&
              result != "Invalid Input")

            GcdLcmVisualization(

              numbers:
              _visualNumbers,

              result:
              _visualResult,

              isGcd:
              selectedMode == 0,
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