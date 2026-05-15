import 'package:flutter/material.dart';

class DiscountVisualization extends StatelessWidget {
  final double originalPrice;
  final double finalPrice;
  final double discountPercent;
  final double discountAmount;
  final bool isReverseMode;

  const DiscountVisualization({
    super.key,
    required this.originalPrice,
    required this.finalPrice,
    required this.discountPercent,
    required this.discountAmount,
    required this.isReverseMode,
  });

  String format(double val) {
    return val % 1 == 0
        ? val.toInt().toString()
        : val.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    double savedPercent =
    originalPrice == 0
        ? 0
        : (discountAmount / originalPrice);

    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,

      children: [
        const SizedBox(height: 24),

        Text(
          isReverseMode
              ? "Original Price Visualization"
              : "Discount Visualization",

          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 20),

        // ✅ PRICE CARDS
        Row(
          children: [
            Expanded(
              child: _buildPriceCard(
                title: "Original",
                value: format(originalPrice),
                color: Colors.blue,
                icon: Icons.sell_rounded,
              ),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: _buildPriceCard(
                title: "Final",
                value: format(finalPrice),
                color: Colors.green,
                icon:
                Icons.shopping_bag_rounded,
              ),
            ),
          ],
        ),

        const SizedBox(height: 14),

        Row(
          children: [
            Expanded(
              child: _buildPriceCard(
                title: "Discount",
                value:
                "${format(discountPercent)}%",
                color: Colors.orange,
                icon:
                Icons.percent_rounded,
              ),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: _buildPriceCard(
                title: "Saved",
                value:
                format(discountAmount),
                color: Colors.red,
                icon:
                Icons.savings_rounded,
              ),
            ),
          ],
        ),

        const SizedBox(height: 30),

        // ✅ VISUAL PRICE BAR
        const Text(
          "Price Comparison",

          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 16),

        Container(
          height: 38,

          decoration: BoxDecoration(
            borderRadius:
            BorderRadius.circular(14),

            color: Colors.grey.shade300,
          ),

          child: Row(
            children: [
              // FINAL PRICE
              Expanded(
                flex:
                ((1 - savedPercent) * 100)
                    .round(),

                child: Container(
                  decoration: BoxDecoration(
                    color:
                    Colors.green.shade400,

                    borderRadius:
                    BorderRadius.horizontal(
                      left:
                      const Radius.circular(
                        14,
                      ),

                      right:
                      savedPercent == 0
                          ? const Radius.circular(
                        14,
                      )
                          : Radius.zero,
                    ),
                  ),

                  child: Center(
                    child: Text(
                      format(finalPrice),

                      style:
                      const TextStyle(
                        color: Colors.white,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),

              // DISCOUNT
              if (savedPercent > 0)
                Expanded(
                  flex:
                  (savedPercent * 100)
                      .round(),

                  child: Container(
                    decoration: BoxDecoration(
                      color:
                      Colors.red.shade400,

                      borderRadius:
                      const BorderRadius.horizontal(
                        right:
                        Radius.circular(
                          14,
                        ),
                      ),
                    ),

                    child: Center(
                      child: Text(
                        "-${format(discountAmount)}",

                        style:
                        const TextStyle(
                          color:
                          Colors.white,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),

        const SizedBox(height: 30),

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
              BorderRadius.circular(18),

              border: Border.all(
                color: Colors.orange,
                width: 2,
              ),
            ),

            child: Text(
              "${format(originalPrice)} - ${format(discountAmount)} = ${format(finalPrice)}",

              textAlign: TextAlign.center,

              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        const SizedBox(height: 24),

        // ✅ SAVINGS VISUAL
        const Text(
          "Savings Progress",

          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 14),

        Row(
          children: List.generate(
            10,
                (index) {
              bool filled =
                  index <
                      (discountPercent / 10)
                          .round();

              return Expanded(
                child: Container(
                  margin:
                  const EdgeInsets.symmetric(
                    horizontal: 3,
                  ),

                  height: 20,

                  decoration: BoxDecoration(
                    color: filled
                        ? Colors.orange
                        : Colors.grey.shade300,

                    borderRadius:
                    BorderRadius.circular(
                      8,
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 8),

        Center(
          child: Text(
            "${format(discountPercent)}% Discount Applied",

            style: TextStyle(
              color: Colors.grey.shade700,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildPriceCard({
    required String title,
    required String value,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding:
      const EdgeInsets.symmetric(
        vertical: 18,
      ),

      decoration: BoxDecoration(
        color: color.withOpacity(0.12),

        borderRadius:
        BorderRadius.circular(18),

        border: Border.all(
          color: color,
          width: 2,
        ),
      ),

      child: Column(
        children: [
          Icon(
            icon,
            color: color,
            size: 28,
          ),

          const SizedBox(height: 10),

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
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}