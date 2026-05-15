import 'package:flutter/material.dart';

import '../../common/calculator_layout.dart';
import '../../common/input_field.dart';

import '../../core/constants/solve_mode.dart';
import '../../core/providers/solve_mode_provider.dart';

import '../../core/engines/discount_predict_engine.dart';

import '../solution/solution_screen.dart';

import '../../core/visualization/discount_visualization.dart';

class DiscountScreen extends StatefulWidget {
  const DiscountScreen({super.key});

  @override
  State<DiscountScreen> createState() =>
      _DiscountScreenState();
}

class _DiscountScreenState
    extends State<DiscountScreen> {

  int selectedMode = 0;

  int previousMode = 0;

  // 0 = Final Price
  // 1 = Original Price

  final TextEditingController val1 =
  TextEditingController();

  final TextEditingController val2 =
  TextEditingController();

  String result = "";

  List<String> steps = [];

  double _visualOriginalPrice = 0;

  double _visualFinalPrice = 0;

  double _visualDiscountPercent = 0;

  double _visualDiscountAmount = 0;

  bool _isReverseMode = false;

  String format(double val) {

    return val % 1 == 0
        ? val.toInt().toString()
        : val.toStringAsFixed(2);
  }

  void calculate() {

    // ================= PREDICT MODE =================

    if (solveModeNotifier.value ==
        SolveMode.predict) {

      try {

        double a = double.parse(val1.text);

        double b = double.parse(val2.text);

        if (a < 0 || b < 0) {
          throw Exception();
        }

        if (selectedMode == 0) {

          // FINAL PRICE MODE

          final session =
          DiscountPredictEngine
              .generateFinalPriceSession(
            a,
            b,
          );

          Navigator.push(

            context,

            MaterialPageRoute(

              builder: (_) => SolutionScreen(
                session: session,
              ),
            ),
          );

        } else {

          // ORIGINAL PRICE MODE

          final session =
          DiscountPredictEngine
              .generateOriginalPriceSession(
            a,
            b,
          );

          Navigator.push(

            context,

            MaterialPageRoute(

              builder: (_) => SolutionScreen(
                session: session,
              ),
            ),
          );
        }

        return;

      } catch (e) {

        setState(() {

          result = "Invalid Input";

          steps = [
            "Enter valid positive numbers"
          ];
        });

        return;
      }
    }

    // ================= NORMAL MODE =================

    try {

      double a = double.parse(val1.text);

      double b = double.parse(val2.text);

      if (a < 0 || b < 0) {

        throw Exception();
      }

      if (b >= 100) {

        throw Exception(
            "Discount too large");
      }

      if (selectedMode == 0) {

        // ✅ FINAL PRICE MODE

        double discountAmount =
            (b / 100) * a;

        double finalPrice =
            a - discountAmount;

        setState(() {

          _visualOriginalPrice = a;

          _visualFinalPrice = finalPrice;

          _visualDiscountPercent = b;

          _visualDiscountAmount =
              discountAmount;

          _isReverseMode = false;

          result =
          "Final Price = "
              "${format(finalPrice)}";

          steps = [

            "Discount Result",

            "1. Calculate discount amount",

            "$b% of ${format(a)} = "
                "${format(b / 100)} × "
                "${format(a)} = "
                "${format(discountAmount)}",

            "2. Subtract discount "
                "from original price",

            "${format(a)} - "
                "${format(discountAmount)} "
                "= ${format(finalPrice)}",

            "3. Final Result",

            "Final Price = "
                "${format(finalPrice)}",
          ];
        });

      } else {

        // ✅ FIND ORIGINAL PRICE

        double originalPrice =
            a / (1 - (b / 100));

        double discountAmount =
            originalPrice - a;

        setState(() {

          _visualOriginalPrice =
              originalPrice;

          _visualFinalPrice = a;

          _visualDiscountPercent = b;

          _visualDiscountAmount =
              discountAmount;

          _isReverseMode = true;

          result =
          "Original Price = "
              "${format(originalPrice)}";

          steps = [

            "Reverse Discount Result",

            "1. Understand formula",

            "Final Price = "
                "Original × "
                "(1 - Discount%)",

            "2. Convert percentage",

            "$b% = "
                "${format(b / 100)}",

            "3. Rearrange formula",

            "Original = "
                "Final ÷ "
                "(1 - Discount)",

            "4. Calculate original price",

            "${format(a)} ÷ "
                "(1 - ${format(b / 100)}) "
                "= "
                "${format(originalPrice)}",

            "5. Verify discount",

            "${format(originalPrice)} - "
                "${format(a)} = "
                "${format(discountAmount)}",
          ];
        });
      }

    } catch (e) {

      setState(() {

        result = "Invalid Input";

        steps = [
          "Enter valid positive numbers "
              "(discount < 100%)"
        ];

        _visualOriginalPrice = 0;

        _visualFinalPrice = 0;

        _visualDiscountPercent = 0;

        _visualDiscountAmount = 0;

        _isReverseMode = false;
      });
    }
  }

  void clear() {

    val1.clear();

    val2.clear();

    setState(() {

      result = "";

      steps = [];

      _visualOriginalPrice = 0;

      _visualFinalPrice = 0;

      _visualDiscountPercent = 0;

      _visualDiscountAmount = 0;

      _isReverseMode = false;
    });
  }

  // ================= VISUALIZATION =================

  Widget _buildVisualization() {

    if (_visualOriginalPrice <= 0) {
      return const SizedBox.shrink();
    }

    return DiscountVisualization(

      originalPrice:
      _visualOriginalPrice,

      finalPrice:
      _visualFinalPrice,

      discountPercent:
      _visualDiscountPercent,

      discountAmount:
      _visualDiscountAmount,

      isReverseMode:
      _isReverseMode,
    );
  }

  // ================= TOGGLE BUTTON =================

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
                ? theme.colorScheme.primary
                : Colors.transparent,

            borderRadius:
            BorderRadius.circular(12),
          ),

          child: Center(

            child: Text(

              text,

              style: TextStyle(

                color: isSelected
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.onSurface,

                fontWeight:
                FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ================= INPUT UI =================

  Widget _buildInput() {

    return Column(

      key: ValueKey(selectedMode),

      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [

        Text(

          selectedMode == 0
              ? "Original Price"
              : "Final Price",

          style: const TextStyle(
            fontWeight:
            FontWeight.w600,
          ),
        ),

        const SizedBox(height: 6),

        InputField(

          controller: val1,

          hint: selectedMode == 0
              ? "e.g., 200"
              : "e.g., 180",
        ),

        const SizedBox(height: 16),

        const Text(

          "Discount (%)",

          style: TextStyle(
            fontWeight:
            FontWeight.w600,
          ),
        ),

        const SizedBox(height: 6),

        InputField(

          controller: val2,

          hint: "e.g., 10",
        ),

        const SizedBox(height: 18),

        // ================= VISUALIZATION =================

        _buildVisualization(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {

    final theme =
    Theme.of(context);

    return CalculatorLayout(

      title: "Discount Calculator",

      showButtons: true,

      inputSection: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          // ================= TABS =================

          Container(

            decoration: BoxDecoration(

              color: theme
                  .colorScheme
                  .surfaceContainerHighest,

              borderRadius:
              BorderRadius.circular(12),
            ),

            child: Row(

              children: [

                _buildToggleButton(
                  "Final Price",
                  0,
                ),

                _buildToggleButton(
                  "Find Original",
                  1,
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ================= ANIMATION =================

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
        ],
      ),

      result: result,

      steps: steps,

      onCalculate: calculate,

      onClear: clear,
    );
  }
}