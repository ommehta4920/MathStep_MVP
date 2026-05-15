import 'package:flutter/material.dart';

class ModuloVisualization extends StatelessWidget {
  final int dividend;
  final int divisor;
  final int quotient;
  final int remainder;

  const ModuloVisualization({
    super.key,
    required this.dividend,
    required this.divisor,
    required this.quotient,
    required this.remainder,
  });

  @override
  Widget build(BuildContext context) {
    final used = divisor * quotient;

    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [
        const SizedBox(height: 24),

        const Text(
          "Modulo Visualization",

          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 20),

        // ✅ FORMULA CARD
        Center(
          child: Container(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 18,
            ),

            decoration: BoxDecoration(
              color: Colors.blue.shade100,

              borderRadius:
              BorderRadius.circular(18),

              border: Border.all(
                color: Colors.blue,
                width: 2,
              ),
            ),

            child: Text(
              "$dividend mod $divisor = $remainder",

              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),

              textAlign: TextAlign.center,
            ),
          ),
        ),

        const SizedBox(height: 24),

        // ✅ DIVISION BLOCKS
        const Text(
          "Division Breakdown",

          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 14),

        Row(
          children: [
            Expanded(
              child: _buildInfoCard(
                title: "Dividend",
                value: "$dividend",
                color: Colors.purple,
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
                color: Colors.green,
              ),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: _buildInfoCard(
                title: "Remainder",
                value: "$remainder",
                color: Colors.red,
              ),
            ),
          ],
        ),

        const SizedBox(height: 28),

        // ✅ VISUAL BLOCKS
        const Text(
          "Repeated Groups",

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
                width: 70,
                padding:
                const EdgeInsets.symmetric(
                  vertical: 16,
                ),

                decoration: BoxDecoration(
                  color: Colors.green.shade100,

                  borderRadius:
                  BorderRadius.circular(
                    14,
                  ),

                  border: Border.all(
                    color: Colors.green,
                    width: 2,
                  ),
                ),

                child: Column(
                  children: [
                    const Icon(
                      Icons.inventory_2_rounded,
                      color: Colors.green,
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

        const SizedBox(height: 20),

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
            spacing: 10,
            runSpacing: 10,

            children: List.generate(
              remainder,
                  (index) {
                return Container(
                  width: 42,
                  height: 42,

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
        ],

        const SizedBox(height: 28),

        // ✅ EQUATION FLOW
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
              "$dividend = ($divisor × $quotient) + $remainder\n"
                  "$dividend = $used + $remainder",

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
        color: color.withValues(alpha: 0.12),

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