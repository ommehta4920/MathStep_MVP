import '../models/solve_session.dart';
import '../models/step_data.dart';

class LcmPredictEngine {

  static SolveSession generateSession(
      int a,
      int b,
      ) {

    List<StepData> steps = [];

    // STEP 1 → FIND GCD
    int x = a;
    int y = b;

    while (y != 0) {

      int q = x ~/ y;

      int r = x % y;

      String correctAnswer = r.toString();

      List<String> options = [

        correctAnswer,

        q.toString(),

        x.toString(),
      ];

      options.shuffle();

      steps.add(

        StepData(

          title: "Find GCD Using Euclidean Division",

          question:
          "What is the remainder when $x is divided by $y?",

          options: options,

          correctAnswer: correctAnswer,

          explanation:
          "$x ÷ $y = $q remainder $r",
        ),
      );

      x = y;

      y = r;
    }

    int gcd = x;

    // STEP 2 → MULTIPLY NUMBERS
    int product = a * b;

    {
      String correctAnswer = product.toString();

      List<String> options = [

        correctAnswer,

        (a + b).toString(),

        (product ~/ 2).toString(),
      ];

      options.shuffle();

      steps.add(

        StepData(

          title: "Multiply Both Numbers",

          question:
          "What is $a × $b ?",

          options: options,

          correctAnswer: correctAnswer,

          explanation:
          "$a × $b = $product",
        ),
      );
    }

    // STEP 3 → DIVIDE BY GCD
    int lcm = product ~/ gcd;

    {
      String correctAnswer = lcm.toString();

      List<String> options = [

        correctAnswer,

        gcd.toString(),

        product.toString(),
      ];

      options.shuffle();

      steps.add(

        StepData(

          title: "Calculate LCM",

          question:
          "What is ($product ÷ $gcd) ?",

          options: options,

          correctAnswer: correctAnswer,

          explanation:
          "LCM = ($a × $b) ÷ GCD = "
              "($product ÷ $gcd) = $lcm",
        ),
      );
    }

    return SolveSession(

      steps: steps,

      finalAnswer: "LCM($a, $b) = $lcm",
    );
  }
}