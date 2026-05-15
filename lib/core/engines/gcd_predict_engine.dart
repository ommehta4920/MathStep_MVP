import '../models/solve_session.dart';
import '../models/step_data.dart';

class GcdPredictEngine {

  static SolveSession generateSession(
      int a,
      int b,
      ) {

    List<StepData> steps = [];

    int x = a;
    int y = b;

    while (y != 0) {

      int q = x ~/ y;

      int r = x % y;

      // CORRECT ANSWER
      String correctAnswer = r.toString();

      // DISTRACTORS
      List<String> options = [

        correctAnswer,

        (q).toString(),

        (x).toString(),
      ];

      options.shuffle();

      steps.add(

        StepData(

          title: "Euclidean Division",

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

    return SolveSession(

      steps: steps,

      finalAnswer: "GCD($a, $b) = $x",
    );
  }
}