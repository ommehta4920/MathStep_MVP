import '../models/solve_session.dart';
import '../models/step_data.dart';

class DivisibilityPredictEngine {

  static SolveSession generateSession(
      int dividend,
      int divisor,
      ) {

    int quotient = dividend ~/ divisor;

    int remainder = dividend % divisor;

    bool divisible = remainder == 0;

    List<StepData> predictSteps = [];

    // ================= STEP 1 =================

    List<String> quotientOptions = [

      quotient.toString(),

      (quotient + 1).toString(),

      quotient > 0
          ? (quotient - 1).toString()
          : "0",
    ];

    quotientOptions.shuffle();

    predictSteps.add(

      StepData(

        title: "Division Step",

        question:
        "What is the quotient when "
            "$dividend is divided by $divisor?",

        options: quotientOptions,

        correctAnswer: quotient.toString(),

        explanation:
        "$dividend ÷ $divisor = $quotient",
      ),
    );

    // ================= STEP 2 =================

    List<String> remainderOptions = [

      remainder.toString(),

      divisor.toString(),

      quotient.toString(),
    ];

    remainderOptions.shuffle();

    predictSteps.add(

      StepData(

        title: "Remainder Step",

        question:
        "What is the remainder when "
            "$dividend is divided by $divisor?",

        options: remainderOptions,

        correctAnswer: remainder.toString(),

        explanation:
        "$dividend mod $divisor = $remainder",
      ),
    );

    // ================= STEP 3 =================

    List<String> divisibilityOptions = [

      "Divisible",

      "Not Divisible",
    ];

    divisibilityOptions.shuffle();

    predictSteps.add(

      StepData(

        title: "Divisibility Check",

        question:
        "Is $dividend divisible by $divisor?",

        options: divisibilityOptions,

        correctAnswer:
        divisible
            ? "Divisible"
            : "Not Divisible",

        explanation:
        divisible
            ? "Since remainder is 0, "
            "$dividend is divisible by $divisor."
            : "Since remainder is not 0, "
            "$dividend is not divisible by $divisor.",
      ),
    );

    // ================= FINAL ANSWER =================

    return SolveSession(

      steps: predictSteps,

      finalAnswer:
      divisible
          ? "$dividend is divisible by $divisor"
          : "$dividend is NOT divisible by $divisor",
    );
  }
}