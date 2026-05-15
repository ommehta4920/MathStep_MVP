import 'package:flutter/material.dart';

import '../../common/calculator_layout.dart';
import '../../common/input_field.dart';

import '../../core/constants/solve_mode.dart';
import '../../core/providers/solve_mode_provider.dart';

import '../../core/engines/percentage_predict_engine.dart';

import '../solution/solution_screen.dart';
import '../../core/visualization/percentage_visualization.dart';

class PercentageScreen extends StatefulWidget {
  const PercentageScreen({super.key});

  @override
  State<PercentageScreen> createState() =>
      _PercentageScreenState();
}

class _PercentageScreenState
    extends State<PercentageScreen> {

  int selectedMode = 0;

  int previousMode = 0;

  final TextEditingController val1 =
  TextEditingController();

  final TextEditingController val2 =
  TextEditingController();

  String result = "";

  List<String> steps = [];

  // ================= VISUAL =================

  double? _visualPercent;

  String _visualLabel = "";

  Color _visualColor = Colors.blue;

  String format(double val) =>
      val % 1 == 0
          ? val.toInt().toString()
          : val.toStringAsFixed(2);

  void calculate() {

    // =========================
    // PREDICT MODE
    // =========================

    if (solveModeNotifier.value ==
        SolveMode.predict) {

      try {

        double a = double.parse(val1.text);

        double b = double.parse(val2.text);

        final session = selectedMode == 0

            ? PercentagePredictEngine
            .generateBasicSession(a, b)

            : selectedMode == 1

            ? PercentagePredictEngine
            .generateDifferenceSession(a, b)

            : PercentagePredictEngine
            .generateDiscountSession(a, b);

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

      double a = double.parse(val1.text);

      double b = double.parse(val2.text);

      // =========================
      // BASIC %
      // =========================

      if (selectedMode == 0) {

        double res = (a / 100) * b;

        setState(() {

          _visualPercent =
              a.clamp(0, 100);

          _visualLabel =
          "${format(a)}%";

          _visualColor =
              Theme.of(context)
                  .colorScheme
                  .primary;

          result =
          "$a% of $b = ${format(res)}";

          steps = [

            "Step-by-Step Calculation",

            "1. Convert percentage to decimal",

            "$a% = ${format(a / 100)}",

            "2. Multiply with number",

            "${format(a / 100)} × ${format(b)} = ${format(res)}",

            "Final Answer: ${format(res)}",
          ];
        });
      }

      // =========================
      // DIFFERENCE
      // =========================

      else if (selectedMode == 1) {

        double difference =
        (a - b).abs();

        double average =
            (a + b) / 2;

        if (average == 0) {
          throw Exception();
        }

        double percent =
            (difference / average) * 100;

        setState(() {

          _visualPercent =
              percent.clamp(0, 100);

          _visualLabel =
          "${percent.toStringAsFixed(1)}%";

          _visualColor =
              Colors.orange;

          result =
          "Percentage Difference = ${percent.toStringAsFixed(2)}%";

          steps = [

            "Step-by-Step Calculation",

            "1. Find the absolute difference",

            "|${format(a)} - ${format(b)}| = ${format(difference)}",

            "2. Calculate the average",

            "(${format(a)} + ${format(b)}) / 2 = ${format(average)}",

            "3. Divide difference by average",

            "${format(difference)} / ${format(average)} = ${(difference / average).toStringAsFixed(4)}",

            "4. Convert to percentage",

            "${(difference / average).toStringAsFixed(4)} × 100 = ${percent.toStringAsFixed(2)}%",

            "Answer: ${percent.toStringAsFixed(2)}%",
          ];
        });
      }

      // =========================
      // DISCOUNT
      // =========================

      else {

        double discountAmount =
            (b / 100) * a;

        double finalPrice =
            a - discountAmount;

        setState(() {

          _visualPercent =
              b.clamp(0, 100);

          _visualLabel =
          "${format(b)}% OFF";

          _visualColor =
              Colors.redAccent;

          result =
          "Final Price = ${format(finalPrice)}";

          steps = [

            "Step-by-Step Calculation",

            "1. Calculate discount amount",

            "$b% of ${format(a)} = ${format(b / 100)} × ${format(a)} = ${format(discountAmount)}",

            "2. Subtract from original price",

            "${format(a)} - ${format(discountAmount)} = ${format(finalPrice)}",

            "Final Answer: ${format(finalPrice)}",
          ];
        });
      }

    } catch (e) {

      setState(() {

        result = "Invalid Input";

        steps = ["Enter valid numbers"];

        _visualPercent = null;

        _visualLabel = "";
      });
    }
  }

  void clear() {

    val1.clear();

    val2.clear();

    setState(() {

      result = "";

      steps = [];

      _visualPercent = null;

      _visualLabel = "";
    });
  }

  // =========================
  // TAB BUTTON
  // =========================

  Widget _buildToggleButton(
      String text,
      int index,
      ) {

    final isSelected =
        selectedMode == index;

    final theme = Theme.of(context);

    return Expanded(

      child: GestureDetector(

        onTap: () {

          setState(() {

            previousMode = selectedMode;

            selectedMode = index;

            clear();
          });
        },

        child: AnimatedContainer(

          duration:
          const Duration(milliseconds: 250),

          margin:
          const EdgeInsets.symmetric(horizontal: 4),

          padding:
          const EdgeInsets.symmetric(vertical: 10),

          decoration: BoxDecoration(

            color: isSelected
                ? theme.colorScheme.primary
                : Colors.transparent,

            borderRadius:
            BorderRadius.circular(10),
          ),

          child: Center(

            child: Text(

              text,

              textAlign: TextAlign.center,

              style: TextStyle(

                fontSize: 13,

                fontWeight: FontWeight.w600,

                color: isSelected
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // =========================
  // BASIC %
  // =========================

  Widget _buildPercentageOfNumber() {

    return Column(

      key: const ValueKey(0),

      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [

        const Text(
          "Percentage (%)",
          style:
          TextStyle(fontWeight: FontWeight.w600),
        ),

        const SizedBox(height: 6),

        InputField(
          controller: val1,
          hint: "Enter percentage",
        ),

        const SizedBox(height: 16),

        const Text(
          "Number",
          style:
          TextStyle(fontWeight: FontWeight.w600),
        ),

        const SizedBox(height: 6),

        InputField(
          controller: val2,
          hint: "Enter number",
        ),
      ],
    );
  }

  // =========================
  // DIFFERENCE
  // =========================

  Widget _buildIncreaseDecrease() {

    return Column(

      key: const ValueKey(1),

      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [

        const Text(
          "Original Value",
          style:
          TextStyle(fontWeight: FontWeight.w600),
        ),

        const SizedBox(height: 6),

        InputField(
          controller: val1,
          hint: "Enter original",
        ),

        const SizedBox(height: 16),

        const Text(
          "New Value",
          style:
          TextStyle(fontWeight: FontWeight.w600),
        ),

        const SizedBox(height: 6),

        InputField(
          controller: val2,
          hint: "Enter new value",
        ),
      ],
    );
  }

  // =========================
  // DISCOUNT
  // =========================

  Widget _buildDiscount() {

    return Column(

      key: const ValueKey(2),

      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [

        const Text(
          "Original Price",
          style:
          TextStyle(fontWeight: FontWeight.w600),
        ),

        const SizedBox(height: 6),

        InputField(
          controller: val1,
          hint: "e.g., 200",
        ),

        const SizedBox(height: 16),

        const Text(
          "Discount (%)",
          style:
          TextStyle(fontWeight: FontWeight.w600),
        ),

        const SizedBox(height: 6),

        InputField(
          controller: val2,
          hint: "e.g., 10",
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    return CalculatorLayout(

      title: "Percentage",

      showButtons: true,

      inputSection: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          // TABS

          Container(

            padding: const EdgeInsets.all(4),

            decoration: BoxDecoration(

              color:
              theme.colorScheme.surfaceContainerHighest,

              borderRadius:
              BorderRadius.circular(14),
            ),

            child: Row(

              children: [

                _buildToggleButton(
                  "Basic %",
                  0,
                ),

                _buildToggleButton(
                  "Difference",
                  1,
                ),

                _buildToggleButton(
                  "Discount",
                  2,
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ANIMATION

          AnimatedSwitcher(

            duration:
            const Duration(milliseconds: 400),

            transitionBuilder:
                (child, animation) {

              final isForward =
                  selectedMode > previousMode;

              final offsetAnimation =
              Tween<Offset>(

                begin:
                Offset(isForward ? 1 : -1, 0),

                end: Offset.zero,

              ).animate(animation);

              return FadeTransition(

                opacity: animation,

                child: SlideTransition(

                  position: offsetAnimation,

                  child: child,
                ),
              );
            },

            child: selectedMode == 0

                ? _buildPercentageOfNumber()

                : selectedMode == 1

                ? _buildIncreaseDecrease()

                : _buildDiscount(),
          ),

          const SizedBox(height: 10),

          // =========================
          // VISUALIZATION
          // =========================

          if (solveModeNotifier.value ==
              SolveMode.quick &&
              _visualPercent != null)

            PercentageVisualization(

              percentage:
              _visualPercent!,

              label:
              selectedMode == 0

                  ? "Percentage Visualization"

                  : selectedMode == 1

                  ? "Difference Visualization"

                  : "Discount Visualization",

              color: _visualColor,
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