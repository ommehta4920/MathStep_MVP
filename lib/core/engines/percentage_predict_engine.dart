import '../models/solve_session.dart';
import '../models/step_data.dart';

class PercentagePredictEngine {

  // =========================
  // BASIC %
  // =========================

  static SolveSession generateBasicSession(
      double percentage,
      double number,
      ) {

    List<StepData> steps = [];

    double decimal = percentage / 100;

    List<String> step1Options = [

      decimal.toStringAsFixed(2),

      percentage.toStringAsFixed(0),

      "1.0",
    ];

    step1Options.shuffle();

    steps.add(

      StepData(

        title: "Convert Percentage",

        question:
        "What is $percentage% as a decimal?",

        options: step1Options,

        correctAnswer:
        decimal.toStringAsFixed(2),

        explanation:
        "$percentage% means $percentage ÷ 100 = ${decimal.toStringAsFixed(2)}",
      ),
    );

    double result = decimal * number;

    List<String> step2Options = [

      result.toStringAsFixed(2),

      number.toStringAsFixed(0),

      (result + 10).toStringAsFixed(2),
    ];

    step2Options.shuffle();

    steps.add(

      StepData(

        title: "Multiply",

        question:
        "What is ${decimal.toStringAsFixed(2)} × $number?",

        options: step2Options,

        correctAnswer:
        result.toStringAsFixed(2),

        explanation:
        "${decimal.toStringAsFixed(2)} × $number = ${result.toStringAsFixed(2)}",
      ),
    );

    return SolveSession(

      steps: steps,

      finalAnswer:
      "$percentage% of $number = ${result.toStringAsFixed(2)}",
    );
  }

  // =========================
  // PERCENTAGE DIFFERENCE
  // =========================

  static SolveSession generateDifferenceSession(
      double a,
      double b,
      ) {

    List<StepData> steps = [];

    double difference = (a - b).abs();

    List<String> step1Options = [

      difference.toStringAsFixed(2),

      (a + b).toStringAsFixed(2),

      a.toStringAsFixed(2),
    ];

    step1Options.shuffle();

    steps.add(

      StepData(

        title: "Find Difference",

        question:
        "What is |$a - $b| ?",

        options: step1Options,

        correctAnswer:
        difference.toStringAsFixed(2),

        explanation:
        "|$a - $b| = ${difference.toStringAsFixed(2)}",
      ),
    );

    double average = (a + b) / 2;

    List<String> step2Options = [

      average.toStringAsFixed(2),

      (a + b).toStringAsFixed(2),

      difference.toStringAsFixed(2),
    ];

    step2Options.shuffle();

    steps.add(

      StepData(

        title: "Find Average",

        question:
        "What is the average of $a and $b?",

        options: step2Options,

        correctAnswer:
        average.toStringAsFixed(2),

        explanation:
        "($a + $b) ÷ 2 = ${average.toStringAsFixed(2)}",
      ),
    );

    double percent =
        (difference / average) * 100;

    List<String> step3Options = [

      percent.toStringAsFixed(2),

      difference.toStringAsFixed(2),

      average.toStringAsFixed(2),
    ];

    step3Options.shuffle();

    steps.add(

      StepData(

        title: "Calculate Percentage",

        question:
        "What is (${difference.toStringAsFixed(2)} ÷ ${average.toStringAsFixed(2)}) × 100 ?",

        options: step3Options,

        correctAnswer:
        percent.toStringAsFixed(2),

        explanation:
        "(${difference.toStringAsFixed(2)} ÷ ${average.toStringAsFixed(2)}) × 100 = ${percent.toStringAsFixed(2)}%",
      ),
    );

    return SolveSession(

      steps: steps,

      finalAnswer:
      "Percentage Difference = ${percent.toStringAsFixed(2)}%",
    );
  }

  // =========================
  // DISCOUNT
  // =========================

  static SolveSession generateDiscountSession(
      double originalPrice,
      double discount,
      ) {

    List<StepData> steps = [];

    double discountDecimal = discount / 100;

    List<String> step1Options = [

      discountDecimal.toStringAsFixed(2),

      discount.toStringAsFixed(0),

      "1.0",
    ];

    step1Options.shuffle();

    steps.add(

      StepData(

        title: "Convert Discount",

        question:
        "What is $discount% as a decimal?",

        options: step1Options,

        correctAnswer:
        discountDecimal.toStringAsFixed(2),

        explanation:
        "$discount% = ${discountDecimal.toStringAsFixed(2)}",
      ),
    );

    double discountAmount =
        originalPrice * discountDecimal;

    List<String> step2Options = [

      discountAmount.toStringAsFixed(2),

      originalPrice.toStringAsFixed(2),

      discount.toStringAsFixed(2),
    ];

    step2Options.shuffle();

    steps.add(

      StepData(

        title: "Calculate Discount",

        question:
        "What is ${discountDecimal.toStringAsFixed(2)} × $originalPrice ?",

        options: step2Options,

        correctAnswer:
        discountAmount.toStringAsFixed(2),

        explanation:
        "${discountDecimal.toStringAsFixed(2)} × $originalPrice = ${discountAmount.toStringAsFixed(2)}",
      ),
    );

    double finalPrice =
        originalPrice - discountAmount;

    List<String> step3Options = [

      finalPrice.toStringAsFixed(2),

      originalPrice.toStringAsFixed(2),

      discountAmount.toStringAsFixed(2),
    ];

    step3Options.shuffle();

    steps.add(

      StepData(

        title: "Find Final Price",

        question:
        "What is $originalPrice - ${discountAmount.toStringAsFixed(2)} ?",

        options: step3Options,

        correctAnswer:
        finalPrice.toStringAsFixed(2),

        explanation:
        "$originalPrice - ${discountAmount.toStringAsFixed(2)} = ${finalPrice.toStringAsFixed(2)}",
      ),
    );

    return SolveSession(

      steps: steps,

      finalAnswer:
      "Final Price = ${finalPrice.toStringAsFixed(2)}",
    );
  }
}