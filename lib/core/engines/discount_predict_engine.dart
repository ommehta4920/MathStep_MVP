import '../models/solve_session.dart';
import '../models/step_data.dart';

class DiscountPredictEngine {

  static SolveSession generateFinalPriceSession(
      double originalPrice,
      double discountPercent,
      ) {

    double discountDecimal =
        discountPercent / 100;

    double discountAmount =
        originalPrice * discountDecimal;

    double finalPrice =
        originalPrice - discountAmount;

    List<StepData> steps = [];

    // ================= STEP 1 =================

    List<String> decimalOptions = [

      discountDecimal.toStringAsFixed(2),

      discountPercent.toStringAsFixed(0),

      (discountDecimal + 0.1)
          .toStringAsFixed(2),
    ];

    decimalOptions.shuffle();

    steps.add(

      StepData(

        title: "Convert Percentage",

        question:
        "What is $discountPercent% "
            "in decimal form?",

        options: decimalOptions,

        correctAnswer:
        discountDecimal.toStringAsFixed(2),

        explanation:
        "$discountPercent% ÷ 100 = "
            "${discountDecimal.toStringAsFixed(2)}",
      ),
    );

    // ================= STEP 2 =================

    List<String> discountOptions = [

      discountAmount.toStringAsFixed(2),

      originalPrice.toStringAsFixed(2),

      finalPrice.toStringAsFixed(2),
    ];

    discountOptions.shuffle();

    steps.add(

      StepData(

        title: "Find Discount Amount",

        question:
        "What is the discount amount "
            "on ${originalPrice.toStringAsFixed(2)} "
            "with $discountPercent% discount?",

        options: discountOptions,

        correctAnswer:
        discountAmount.toStringAsFixed(2),

        explanation:
        "${originalPrice.toStringAsFixed(2)} × "
            "${discountDecimal.toStringAsFixed(2)} "
            "= ${discountAmount.toStringAsFixed(2)}",
      ),
    );

    // ================= STEP 3 =================

    List<String> finalOptions = [

      finalPrice.toStringAsFixed(2),

      originalPrice.toStringAsFixed(2),

      discountAmount.toStringAsFixed(2),
    ];

    finalOptions.shuffle();

    steps.add(

      StepData(

        title: "Calculate Final Price",

        question:
        "What is the final price after "
            "$discountPercent% discount?",

        options: finalOptions,

        correctAnswer:
        finalPrice.toStringAsFixed(2),

        explanation:
        "${originalPrice.toStringAsFixed(2)} - "
            "${discountAmount.toStringAsFixed(2)} "
            "= ${finalPrice.toStringAsFixed(2)}",
      ),
    );

    return SolveSession(

      steps: steps,

      finalAnswer:
      "Final Price = "
          "${finalPrice.toStringAsFixed(2)}",
    );
  }

  // =========================================================

  static SolveSession generateOriginalPriceSession(
      double finalPrice,
      double discountPercent,
      ) {

    double discountDecimal =
        discountPercent / 100;

    double originalPrice =
        finalPrice / (1 - discountDecimal);

    List<StepData> steps = [];

    // ================= STEP 1 =================

    List<String> decimalOptions = [

      discountDecimal.toStringAsFixed(2),

      discountPercent.toStringAsFixed(0),

      (discountDecimal + 0.1)
          .toStringAsFixed(2),
    ];

    decimalOptions.shuffle();

    steps.add(

      StepData(

        title: "Convert Percentage",

        question:
        "What is $discountPercent% "
            "in decimal form?",

        options: decimalOptions,

        correctAnswer:
        discountDecimal.toStringAsFixed(2),

        explanation:
        "$discountPercent% ÷ 100 = "
            "${discountDecimal.toStringAsFixed(2)}",
      ),
    );

    // ================= STEP 2 =================

    List<String> formulaOptions = [

      (1 - discountDecimal)
          .toStringAsFixed(2),

      discountDecimal.toStringAsFixed(2),

      finalPrice.toStringAsFixed(2),
    ];

    formulaOptions.shuffle();

    steps.add(

      StepData(

        title: "Discount Formula",

        question:
        "What is the value of "
            "(1 - discount)?",

        options: formulaOptions,

        correctAnswer:
        (1 - discountDecimal)
            .toStringAsFixed(2),

        explanation:
        "1 - ${discountDecimal.toStringAsFixed(2)} "
            "= ${(1 - discountDecimal).toStringAsFixed(2)}",
      ),
    );

    // ================= STEP 3 =================

    List<String> originalOptions = [

      originalPrice.toStringAsFixed(2),

      finalPrice.toStringAsFixed(2),

      (originalPrice + 20)
          .toStringAsFixed(2),
    ];

    originalOptions.shuffle();

    steps.add(

      StepData(

        title: "Find Original Price",

        question:
        "What was the original price "
            "before discount?",

        options: originalOptions,

        correctAnswer:
        originalPrice.toStringAsFixed(2),

        explanation:
        "${finalPrice.toStringAsFixed(2)} ÷ "
            "${(1 - discountDecimal).toStringAsFixed(2)} "
            "= ${originalPrice.toStringAsFixed(2)}",
      ),
    );

    return SolveSession(

      steps: steps,

      finalAnswer:
      "Original Price = "
          "${originalPrice.toStringAsFixed(2)}",
    );
  }
}