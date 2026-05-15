import 'package:flutter/material.dart';

class PrimeFactorVisualization extends StatelessWidget {
  final int number;
  final List<int> factors;

  const PrimeFactorVisualization({
    super.key,
    required this.number,
    required this.factors,
  });

  Map<int, int> _getFrequency() {
    Map<int, int> freq = {};

    for (var factor in factors) {
      freq[factor] = (freq[factor] ?? 0) + 1;
    }

    return freq;
  }

  @override
  Widget build(BuildContext context) {
    final freq = _getFrequency();

    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [
        const SizedBox(height: 24),

        const Text(
          "Prime Factor Visualization",

          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 20),

        // ✅ ORIGINAL NUMBER
        Center(
          child: Container(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 28,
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
              "$number",

              style: const TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        const SizedBox(height: 24),

        // ✅ FACTOR CHAIN
        const Text(
          "Prime Factors",

          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 12),

        Wrap(
          alignment: WrapAlignment.start,
          spacing: 10,
          runSpacing: 10,

          children: factors.map((factor) {
            return AnimatedContainer(
              duration:
              const Duration(
                milliseconds: 400,
              ),

              padding:
              const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 14,
              ),

              decoration: BoxDecoration(
                color: Colors.green.shade100,

                borderRadius:
                BorderRadius.circular(14),

                border: Border.all(
                  color: Colors.green,
                  width: 2,
                ),
              ),

              child: Text(
                "$factor",

                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 24),

        // ✅ EXPONENT FORM
        const Text(
          "Exponent Form",

          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 12),

        Wrap(
          alignment: WrapAlignment.start,
          spacing: 10,
          runSpacing: 10,

          children: freq.entries.map((entry) {
            return Container(
              padding:
              const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 14,
              ),

              decoration: BoxDecoration(
                color: Colors.orange.shade100,

                borderRadius:
                BorderRadius.circular(14),

                border: Border.all(
                  color: Colors.orange,
                  width: 2,
                ),
              ),

              child: Text(
                entry.value == 1
                    ? "${entry.key}"
                    : "${entry.key}^${entry.value}",

                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 24),

        // ✅ FACTOR TREE STYLE
        const Text(
          "Factor Tree",

          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 14),

        Column(
          children: List.generate(
            factors.length,
                (index) {
              final factor = factors[index];

              return Padding(
                padding:
                const EdgeInsets.only(
                  bottom: 12,
                ),

                child: Row(
                  mainAxisAlignment:
                  MainAxisAlignment.center,

                  children: [
                    if (index != 0)
                      Container(
                        width: 2,
                        height: 24,
                        color: Colors.grey,
                      ),

                    Container(
                      margin:
                      const EdgeInsets.only(
                        left: 10,
                      ),

                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),

                      decoration: BoxDecoration(
                        color:
                        Colors.purple.shade100,

                        borderRadius:
                        BorderRadius.circular(
                          14,
                        ),

                        border: Border.all(
                          color: Colors.purple,
                          width: 2,
                        ),
                      ),

                      child: Text(
                        "$factor",

                        style:
                        const TextStyle(
                          fontSize: 20,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 20),
      ],
    );
  }
}