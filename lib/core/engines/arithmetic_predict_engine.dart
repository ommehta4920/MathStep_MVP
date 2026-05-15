import 'dart:math';

import '../models/solve_session.dart';
import '../models/step_data.dart';

class ArithmeticPredictEngine {

  static SolveSession generateSession(String expression) {

    List<StepData> steps = [];

    String exp = expression
        .replaceAll(' ', '')
        .replaceAll('×', '*')
        .replaceAll('÷', '/');

    // =============================
    // STEP 1 → MULTIPLY / DIVIDE / MODULO
    // =============================

    RegExp md = RegExp(
      r'(-?\d+\.?\d*)([\*\/%])(-?\d+\.?\d*)',
    );

    while (md.hasMatch(exp)) {

      var match = md.firstMatch(exp)!;

      double a = double.parse(match.group(1)!);

      String op = match.group(2)!;

      double b = double.parse(match.group(3)!);

      double answer;

      String title;

      String explanation;

      if (op == '*') {

        answer = a * b;

        title = "Multiplication";

        explanation =
        "${_formatNumber(a)} × ${_formatNumber(b)} = ${_formatNumber(answer)}";

      } else if (op == '/') {

        answer = a / b;

        title = "Division";

        explanation =
        "${_formatNumber(a)} ÷ ${_formatNumber(b)} = ${_formatNumber(answer)}";

      } else {

        answer = a % b;

        title = "Modulo";

        explanation =
        "${_formatNumber(a)} % ${_formatNumber(b)} = ${_formatNumber(answer)}";
      }

      String correctAnswer = _formatNumber(answer);

      List<String> options = _generateOptions(answer);

      steps.add(

        StepData(

          title: title,

          question:
          "What is ${_formatNumber(a)} "
              "${_symbol(op)} "
              "${_formatNumber(b)} ?",

          options: options,

          correctAnswer: correctAnswer,

          explanation: explanation,
        ),
      );

      exp = exp.replaceFirst(
        match.group(0)!,
        answer.toString(),
      );
    }

    // =============================
    // STEP 2 → ADD / SUBTRACT
    // =============================

    RegExp as = RegExp(
      r'(-?\d+\.?\d*)([\+\-])(-?\d+\.?\d*)',
    );

    while (as.hasMatch(exp)) {

      var match = as.firstMatch(exp)!;

      double a = double.parse(match.group(1)!);

      String op = match.group(2)!;

      double b = double.parse(match.group(3)!);

      double answer =
      op == '+'
          ? a + b
          : a - b;

      String correctAnswer =
      _formatNumber(answer);

      List<String> options =
      _generateOptions(answer);

      steps.add(

        StepData(

          title:
          op == '+'
              ? "Addition"
              : "Subtraction",

          question:
          "What is ${_formatNumber(a)} "
              "${_symbol(op)} "
              "${_formatNumber(b)} ?",

          options: options,

          correctAnswer: correctAnswer,

          explanation:
          "${_formatNumber(a)} "
              "${_symbol(op)} "
              "${_formatNumber(b)} "
              "= $correctAnswer",
        ),
      );

      exp = exp.replaceFirst(
        match.group(0)!,
        answer.toString(),
      );
    }

    return SolveSession(

      steps: steps,

      finalAnswer:
      _formatNumber(double.parse(exp)),
    );
  }

  // =============================
  // OPTIONS
  // =============================

  static List<String> _generateOptions(
      double correct,
      ) {

    Random random = Random();

    Set<String> options = {
      _formatNumber(correct),
    };

    while (options.length < 4) {

      double offset =
          random.nextInt(10) + 1;

      double fake =
          correct +
              (random.nextBool()
                  ? offset
                  : -offset);

      options.add(
        _formatNumber(fake),
      );
    }

    List<String> finalOptions =
    options.toList();

    finalOptions.shuffle();

    return finalOptions;
  }

  // =============================
  // FORMAT
  // =============================

  static String _formatNumber(
      double value,
      ) {

    if (value % 1 == 0) {
      return value.toInt().toString();
    }

    return value.toStringAsFixed(2);
  }

  static String _symbol(String op) {

    switch (op) {

      case '*':
        return '×';

      case '/':
        return '÷';

      case '%':
        return '%';

      default:
        return op;
    }
  }
}