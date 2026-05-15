import 'package:flutter/material.dart';

class DivisibilityVisualization extends StatelessWidget {
  final int dividend;
  final int divisor;
  final int quotient;
  final int remainder;
  final bool isDivisible;

  const DivisibilityVisualization({
    super.key,
    required this.dividend,
    required this.divisor,
    required this.quotient,
    required this.remainder,
    required this.isDivisible,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [
        const SizedBox(height: 24),

        Text(
          isDivisible
              ? "Divisible Visualization"
              : "Not Divisible Visualization",

          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 20),

        // ✅ RESULT CARD
        Center(
          child: Container(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 18,
            ),

            decoration: BoxDecoration(
              color: isDivisible
                  ? Colors.green.shade100
                  : Colors.red.shade100,

              borderRadius:
              BorderRadius.circular(18),

              border: Border.all(
                color: isDivisible
                    ? Colors.green
                    : Colors.red,
                width: 2,
              ),
            ),

            child: Column(
              children: [
                Icon(
                  isDivisible
                      ? Icons.check_circle
                      : Icons.cancel,

                  color: isDivisible
                      ? Colors.green
                      : Colors.red,

                  size: 50,
                ),

                const SizedBox(height: 12),

                Text(
                  isDivisible
                      ? "$dividend is divisible by $divisor"
                      : "$dividend is NOT divisible by $divisor",

                  textAlign: TextAlign.center,

                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 28),

        // ✅ NUMBER INFO
        Row(
          children: [
            Expanded(
              child: _buildInfoCard(
                title: "Dividend",
                value: "$dividend",
                color: Colors.blue,
              ),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: _buildInfoCard(
                title: "Divisor",
                value: "$divisor",
                color: Colors.orange,
              ),
            ),
          ],
        ),

        const SizedBox(height: 14),

        Row(
          children: [
            Expanded(
              child: _buildInfoCard(
                title: "Quotient",
                value: "$quotient",
                color: Colors.purple,
              ),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: _buildInfoCard(
                title: "Remainder",
                value: "$remainder",
                color: remainder == 0
                    ? Colors.green
                    : Colors.red,
              ),
            ),
          ],
        ),

        const SizedBox(height: 28),

        // ✅ GROUP VISUALIZATION
        const Text(
          "Division Groups",

          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 14),

        Wrap(
          alignment: WrapAlignment.start,
          spacing: 10,
          runSpacing: 10,

          children: List.generate(
            quotient,
                (index) {
              return Container(
                width: 75,

                padding:
                const EdgeInsets.symmetric(
                  vertical: 16,
                ),

                decoration: BoxDecoration(
                  color: Colors.blue.shade100,

                  borderRadius:
                  BorderRadius.circular(
                    14,
                  ),

                  border: Border.all(
                    color: Colors.blue,
                    width: 2,
                  ),
                ),

                child: Column(
                  children: [
                    const Icon(
                      Icons.grid_view_rounded,
                      color: Colors.blue,
                    ),

                    const SizedBox(height: 6),

                    Text(
                      "$divisor",

                      style: const TextStyle(
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 24),

        // ✅ REMAINDER VISUAL
        if (remainder > 0) ...[
          const Text(
            "Remaining Items",

            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 14),

          Wrap(
            alignment: WrapAlignment.start,
            spacing: 10,
            runSpacing: 10,

            children: List.generate(
              remainder,
                  (index) {
                return Container(
                  width: 40,
                  height: 40,

                  decoration: BoxDecoration(
                    color: Colors.red.shade100,

                    shape: BoxShape.circle,

                    border: Border.all(
                      color: Colors.red,
                      width: 2,
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 24),
        ],

        // ✅ EQUATION CARD
        Center(
          child: Container(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 16,
            ),

            decoration: BoxDecoration(
              color: Colors.orange.shade100,

              borderRadius:
              BorderRadius.circular(16),

              border: Border.all(
                color: Colors.orange,
                width: 2,
              ),
            ),

            child: Text(
              "$dividend = ($divisor × $quotient) + $remainder",

              textAlign: TextAlign.center,

              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildInfoCard({
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      padding:
      const EdgeInsets.symmetric(
        vertical: 18,
      ),

      decoration: BoxDecoration(
        color: color.withOpacity(0.12),

        borderRadius:
        BorderRadius.circular(16),

        border: Border.all(
          color: color,
          width: 2,
        ),
      ),

      child: Column(
        children: [
          Text(
            title,

            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            value,

            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}