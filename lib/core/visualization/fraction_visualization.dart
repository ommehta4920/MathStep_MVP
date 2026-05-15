import 'package:flutter/material.dart';

class FractionVisualization extends StatelessWidget {
  final int numerator;
  final int denominator;

  const FractionVisualization({
    super.key,
    required this.numerator,
    required this.denominator,
  });

  @override
  Widget build(BuildContext context) {
    if (denominator == 0) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),

        const Text(
          "Fraction Visualization",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 16),

        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: List.generate(denominator, (index) {
            bool filled = index < numerator.clamp(0, denominator);

            return AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: filled
                    ? Colors.blue
                    : Colors.grey.shade300,
                border: Border.all(
                  color: Colors.blue,
                  width: 2,
                ),
              ),
            );
          }),
        ),

        const SizedBox(height: 16),

        Text(
          "$numerator out of $denominator parts are filled",
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}