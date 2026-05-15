import 'package:flutter/material.dart';

class ArithmeticVisualization extends StatelessWidget {
  final String expression;
  final List<String> operationSteps;
  final String finalAnswer;

  const ArithmeticVisualization({
    super.key,
    required this.expression,
    required this.operationSteps,
    required this.finalAnswer,
  });

  List<String> _tokenize(String exp) {
    return exp
        .replaceAll('×', '*')
        .replaceAll('÷', '/')
        .split(RegExp(r'([+\-*/%])'))
        .where((e) => e.trim().isNotEmpty)
        .toList();
  }

  List<String> _operators(String exp) {
    return RegExp(r'([+\-*/%])')
        .allMatches(exp)
        .map((e) => e.group(0)!)
        .toList();
  }

  String _symbol(String op) {
    switch (op) {
      case '*':
        return '×';
      case '/':
        return '÷';
      default:
        return op;
    }
  }

  @override
  Widget build(BuildContext context) {
    final numbers =
    _tokenize(expression);

    final operators =
    _operators(expression);

    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [
        const SizedBox(height: 24),

        const Text(
          "Calculation Visualization",

          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 18),

        // ✅ EXPRESSION VIEW
        const Text(
          "Expression",

          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),

        const SizedBox(height: 12),

        Wrap(
          alignment: WrapAlignment.start,
          crossAxisAlignment:
          WrapCrossAlignment.center,

          spacing: 8,
          runSpacing: 10,

          children: [
            for (int i = 0;
            i < numbers.length;
            i++) ...[
              _buildNumberCard(
                numbers[i],
              ),

              if (i < operators.length)
                Padding(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 2,
                  ),

                  child: Text(
                    _symbol(
                      operators[i],
                    ),

                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ],
        ),

        const SizedBox(height: 28),

        // ✅ STEP FLOW
        const Text(
          "Operation Steps",

          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),

        const SizedBox(height: 14),

        Column(
          children:
          operationSteps.asMap().entries.map(
                (entry) {
              int index = entry.key;
              String step = entry.value;

              return Padding(
                padding:
                const EdgeInsets.only(
                  bottom: 14,
                ),

                child: Row(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [
                    Container(
                      width: 34,
                      height: 34,

                      decoration:
                      BoxDecoration(
                        color:
                        Colors.orange,

                        shape:
                        BoxShape.circle,
                      ),

                      child: Center(
                        child: Text(
                          "${index + 1}",

                          style:
                          const TextStyle(
                            color:
                            Colors.white,

                            fontWeight:
                            FontWeight
                                .bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Container(
                        padding:
                        const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),

                        decoration:
                        BoxDecoration(
                          color: Colors
                              .blue.shade50,

                          borderRadius:
                          BorderRadius.circular(
                            16,
                          ),

                          border:
                          Border.all(
                            color:
                            Colors.blue,

                            width: 1.5,
                          ),
                        ),

                        child: Text(
                          step,

                          style:
                          const TextStyle(
                            fontSize: 16,
                            fontWeight:
                            FontWeight
                                .w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ).toList(),
        ),

        const SizedBox(height: 24),

        // ✅ FINAL ANSWER
        Center(
          child: Container(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 28,
              vertical: 20,
            ),

            decoration: BoxDecoration(
              color: Colors.green.shade100,

              borderRadius:
              BorderRadius.circular(22),

              border: Border.all(
                color: Colors.green,
                width: 2,
              ),
            ),

            child: Column(
              children: [
                const Text(
                  "Final Answer",

                  style: TextStyle(
                    fontWeight:
                    FontWeight.w600,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  finalAnswer,

                  style: const TextStyle(
                    fontSize: 34,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildNumberCard(
      String value,
      ) {
    return Container(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),

      decoration: BoxDecoration(
        color: Colors.purple.shade100,

        borderRadius:
        BorderRadius.circular(14),

        border: Border.all(
          color: Colors.purple,
          width: 2,
        ),
      ),

      child: Text(
        value,

        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}