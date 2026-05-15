import '../models/solve_session.dart';
import '../models/step_data.dart';

class PrimeFactorPredictEngine {

  static SolveSession generateSession(int number) {

    List<StepData> steps = [];

    int n = number;

    int divisor = 2;

    List<int> factors = [];

    while (n > 1) {

      if (n % divisor == 0) {

        int next = n ~/ divisor;

        String correctAnswer = next.toString();

        List<String> options = [

          correctAnswer,

          divisor.toString(),

          n.toString(),
        ];

        options.shuffle();

        steps.add(

          StepData(

            title: "Prime Division",

            question:
            "What is $n ÷ $divisor ?",

            options: options,

            correctAnswer: correctAnswer,

            explanation:
            "$n ÷ $divisor = $next",
          ),
        );

        factors.add(divisor);

        n = next;

      } else {

        divisor++;
      }
    }

    // EXPONENT FORM
    Map<int, int> freq = {};

    for (var factor in factors) {

      freq[factor] = (freq[factor] ?? 0) + 1;
    }

    String exponentForm = freq.entries.map((e) {

      return e.value == 1

          ? "${e.key}"

          : "${e.key}^${e.value}";

    }).join(" × ");

    return SolveSession(

      steps: steps,

      finalAnswer:
      "$number = $exponentForm",
    );
  }
}