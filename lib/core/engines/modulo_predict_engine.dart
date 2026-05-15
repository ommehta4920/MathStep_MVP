import '../models/solve_session.dart';
import '../models/step_data.dart';

class ModuloPredictEngine {

  static SolveSession generateSession(
      int dividend,
      int divisor,
      ) {

    List<StepData> steps = [];

    int quotient = dividend ~/ divisor;

    int product = divisor * quotient;

    int remainder = dividend % divisor;

    // STEP 1 → QUOTIENT
        {
      String correctAnswer = quotient.toString();

      List<String> options = [

        correctAnswer,

        remainder.toString(),

        divisor.toString(),
      ];

      options.shuffle();

      steps.add(

        StepData(

          title: "Find Integer Quotient",

          question:
          "What is the integer quotient of "
              "$dividend ÷ $divisor ?",

          options: options,

          correctAnswer: correctAnswer,

          explanation:
          "$dividend ÷ $divisor = "
              "$quotient remainder $remainder",
        ),
      );
    }

    // STEP 2 → MULTIPLY
        {
      String correctAnswer = product.toString();

      List<String> options = [

        correctAnswer,

        quotient.toString(),

        remainder.toString(),
      ];

      options.shuffle();

      steps.add(

        StepData(

          title: "Multiply Divisor and Quotient",

          question:
          "What is $divisor × $quotient ?",

          options: options,

          correctAnswer: correctAnswer,

          explanation:
          "$divisor × $quotient = $product",
        ),
      );
    }

    // STEP 3 → REMAINDER
        {
      String correctAnswer = remainder.toString();

      List<String> options = [

        correctAnswer,

        quotient.toString(),

        product.toString(),
      ];

      options.shuffle();

      steps.add(

        StepData(

          title: "Find Remainder",

          question:
          "What is $dividend - $product ?",

          options: options,

          correctAnswer: correctAnswer,

          explanation:
          "$dividend - $product = $remainder",
        ),
      );
    }

    return SolveSession(

      steps: steps,

      finalAnswer:
      "$dividend mod $divisor = $remainder",
    );
  }
}