import 'package:flutter/material.dart';

class GcdLcmVisualization extends StatelessWidget {
  final List<int> numbers;
  final int result;
  final bool isGcd;

  const GcdLcmVisualization({
    super.key,
    required this.numbers,
    required this.result,
    required this.isGcd,
  });

  // ✅ COMMON FACTORS
  List<int> _getCommonFactors(List<int> nums) {
    int minNum = nums.reduce(
          (a, b) => a < b ? a : b,
    );

    List<int> factors = [];

    for (int i = 1; i <= minNum; i++) {
      bool common = true;

      for (int n in nums) {
        if (n % i != 0) {
          common = false;
          break;
        }
      }

      if (common) {
        factors.add(i);
      }
    }

    return factors;
  }

  // ✅ GET MULTIPLES FOR LCM
  List<int> _getMultiples(int number) {
    return List.generate(
      10,
          (index) => number * (index + 1),
    );
  }

  @override
  Widget build(BuildContext context) {
    final commonFactors =
    _getCommonFactors(numbers);

    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [
        const SizedBox(height: 24),

        // ✅ TITLE
        Text(
          isGcd
              ? "Common Factors Visualization"
              : "Common Multiples Visualization",

          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 20),

        // ✅ NUMBER CARDS
        Wrap(
          alignment: WrapAlignment.start,
          spacing: 10,
          runSpacing: 10,

          children: numbers.map((n) {
            return Container(
              padding:
              const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 14,
              ),

              decoration: BoxDecoration(
                color: isGcd
                    ? Colors.blue.shade50
                    : Colors.orange.shade50,

                borderRadius:
                BorderRadius.circular(14),

                border: Border.all(
                  color: isGcd
                      ? Colors.blue
                      : Colors.orange,
                  width: 2,
                ),
              ),

              child: Text(
                "$n",

                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 24),

        // ================= GCD =================
        if (isGcd) ...[
          const Text(
            "Common Factors",

            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 12),

          Wrap(
            alignment: WrapAlignment.start,
            spacing: 8,
            runSpacing: 8,

            children:
            commonFactors.map((factor) {
              final isGreatest =
                  factor == result;

              return AnimatedContainer(
                duration:
                const Duration(
                  milliseconds: 400,
                ),

                padding:
                const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),

                decoration: BoxDecoration(
                  color: isGreatest
                      ? Colors.green
                      : Colors.grey.shade300,

                  borderRadius:
                  BorderRadius.circular(12),
                ),

                child: Text(
                  "$factor",

                  style: TextStyle(
                    color: isGreatest
                        ? Colors.white
                        : Colors.black,

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              );
            }).toList(),
          ),
        ]

        // ================= LCM =================
        else ...[
          const Text(
            "Multiples",

            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 14),

          // ✅ MULTIPLES FOR EACH NUMBER
          Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: numbers.map((number) {
              final multiples =
              _getMultiples(number);

              return Padding(
                padding:
                const EdgeInsets.only(
                  bottom: 16,
                ),

                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [
                    Text(
                      "Multiples of $number",

                      style: const TextStyle(
                        fontWeight:
                        FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Wrap(
                      alignment:
                      WrapAlignment.start,

                      spacing: 8,
                      runSpacing: 8,

                      children: multiples
                          .map((multiple) {
                        final isLcm =
                            multiple ==
                                result;

                        return AnimatedContainer(
                          duration:
                          const Duration(
                            milliseconds: 400,
                          ),

                          padding:
                          const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),

                          decoration:
                          BoxDecoration(
                            color: isLcm
                                ? Colors.orange
                                : Colors
                                .grey
                                .shade300,

                            borderRadius:
                            BorderRadius
                                .circular(
                              12,
                            ),
                          ),

                          child: Text(
                            "$multiple",

                            style: TextStyle(
                              color: isLcm
                                  ? Colors
                                  .white
                                  : Colors
                                  .black,

                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 10),

          // ✅ FINAL LCM CARD
          Center(
            child: Container(
              padding:
              const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 18,
              ),

              decoration: BoxDecoration(
                color: Colors.orange.shade100,

                borderRadius:
                BorderRadius.circular(18),

                border: Border.all(
                  color: Colors.orange,
                  width: 2,
                ),
              ),

              child: Column(
                children: [
                  const Text(
                    "Least Common Multiple",

                    style: TextStyle(
                      fontWeight:
                      FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "$result",

                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],

        const SizedBox(height: 20),
      ],
    );
  }
}