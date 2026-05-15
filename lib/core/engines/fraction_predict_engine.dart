import '../models/solve_session.dart';
import '../models/step_data.dart';

class FractionPredictEngine {

  static SolveSession generateSession(
      int numerator,
      int denominator,
      ) {

    List<StepData> steps = [];

    int gcd = _gcd(
      numerator.abs(),
      denominator.abs(),
    );

    // =========================
    // STEP 1
    // =========================

    List<String> step1Options = [

      gcd.toString(),

      "1",

      numerator.toString(),
    ];

    step1Options.shuffle();

    steps.add(

      StepData(

        title: "Find GCD",

        question:
        "What is the GCD of "
            "$numerator and $denominator?",

        options: step1Options,

        correctAnswer:
        gcd.toString(),

        explanation:
        "The greatest common divisor "
            "of $numerator and "
            "$denominator is $gcd.",
      ),
    );

    // =========================
    // STEP 2
    // =========================

    int simplifiedNum =
        numerator ~/ gcd;

    List<String> step2Options = [

      simplifiedNum.toString(),

      numerator.toString(),

      gcd.toString(),
    ];

    step2Options.shuffle();

    steps.add(

      StepData(

        title: "Simplify Numerator",

        question:
        "What is $numerator ÷ $gcd ?",

        options: step2Options,

        correctAnswer:
        simplifiedNum.toString(),

        explanation:
        "$numerator ÷ $gcd = "
            "$simplifiedNum",
      ),
    );

    // =========================
    // STEP 3
    // =========================

    int simplifiedDen =
        denominator ~/ gcd;

    List<String> step3Options = [

      simplifiedDen.toString(),

      denominator.toString(),

      gcd.toString(),
    ];

    step3Options.shuffle();

    steps.add(

      StepData(

        title: "Simplify Denominator",

        question:
        "What is $denominator ÷ $gcd ?",

        options: step3Options,

        correctAnswer:
        simplifiedDen.toString(),

        explanation:
        "$denominator ÷ $gcd = "
            "$simplifiedDen",
      ),
    );

    return SolveSession(

      steps: steps,

      finalAnswer:
      "$numerator/$denominator = "
          "$simplifiedNum/$simplifiedDen",
    );
  }

  static int _gcd(int a, int b) {

    while (b != 0) {

      int temp = b;

      b = a % b;

      a = temp;
    }

    return a;
  }
}