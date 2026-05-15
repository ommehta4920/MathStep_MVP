import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../core/models/solve_session.dart';
import '../../core/models/step_data.dart';

class SolutionScreen extends StatefulWidget {
  final SolveSession session;

  const SolutionScreen({
    super.key,
    required this.session,
  });

  @override
  State<SolutionScreen> createState() => _SolutionScreenState();
}

class _SolutionScreenState extends State<SolutionScreen> {

  int currentStepIndex = 0;

  String? selectedAnswer;

  bool answered = false;

  bool showFinalAnswer = false;

  int score = 0;

  StepData get currentStep =>
      widget.session.steps[currentStepIndex];

  void selectAnswer(String answer) {

    if (answered) return;

    setState(() {

      selectedAnswer = answer;

      answered = true;

      if (answer == currentStep.correctAnswer) {
        score++;
      }
    });
  }

  void nextStep() {

    if (currentStepIndex <
        widget.session.steps.length - 1) {

      setState(() {

        currentStepIndex++;

        selectedAnswer = null;

        answered = false;
      });

    } else {

      setState(() {
        showFinalAnswer = true;
      });
    }
  }

  void skipToFinalAnswer() async {

    final shouldSkip = await showDialog<bool>(

      context: context,

      builder: (context) {

        return AlertDialog(

          title: const Text(
            "Skip Learning?",
          ),

          content: const Text(
            "You are about to skip all remaining "
                "learning steps.\n\n"
                "Learning step-by-step helps you "
                "understand math better.\n\n"
                "Are you sure you want to reveal "
                "the final answer?",
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text("Continue Learning"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text("Reveal Answer"),
            ),
          ],
        );
      },
    );

    if (shouldSkip == true) {

      setState(() {
        showFinalAnswer = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    final isCorrect =
        selectedAnswer == currentStep.correctAnswer;

    return Scaffold(

      appBar: AppBar(
        title: const Text("Predict & Learn"),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: showFinalAnswer
              ? _buildFinalAnswer()
              : _buildStepUI(isCorrect),
        ),
      ),
    );
  }

  Widget _buildStepUI(bool isCorrect) {

    double progress =
        (currentStepIndex + 1) /
            widget.session.steps.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // PROGRESS CARD
        Container(
          padding: const EdgeInsets.all(16),

          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.blue.shade400,
                Colors.purple.shade400,
              ],
            ),

            borderRadius: BorderRadius.circular(20),
          ),

          child: Column(
            children: [

              Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

                children: [

                  const Text(
                    "Your Progress",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    "${currentStepIndex + 1}"
                        "/${widget.session.steps.length}",

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              ClipRRect(
                borderRadius: BorderRadius.circular(20),

                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 12,

                  backgroundColor:
                  Colors.white.withValues(alpha: 0.3),

                  valueColor:
                  const AlwaysStoppedAnimation(
                    Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        Align(
          alignment: Alignment.centerRight,

          child: TextButton.icon(

            onPressed: skipToFinalAnswer,

            icon: const Icon(Icons.skip_next),

            label: const Text(
              "Skip to Answer",
            ),
          ),
        ),

        // TITLE
        Text(
          currentStep.title,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        // QUESTION
        Text(
          currentStep.question,
          style: const TextStyle(
            fontSize: 18,
          ),
        ),

        const SizedBox(height: 24),

        // OPTIONS
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [

                ...currentStep.options.map((option) {

                  Color backgroundColor = Colors.white;

                  if (answered) {

                    if (option ==
                        currentStep.correctAnswer) {

                      backgroundColor =
                          Colors.green.shade300;

                    } else if (option ==
                        selectedAnswer) {

                      backgroundColor =
                          Colors.red.shade300;
                    }
                  }

                  return Container(
                    margin:
                    const EdgeInsets.only(bottom: 12),

                    child: InkWell(

                      onTap: () =>
                          selectAnswer(option),

                      borderRadius:
                      BorderRadius.circular(14),

                      child: AnimatedContainer(

                        duration:
                        const Duration(milliseconds: 250),

                        padding:
                        const EdgeInsets.all(16),

                        decoration: BoxDecoration(
                          color: backgroundColor,

                          borderRadius:
                          BorderRadius.circular(14),

                          border: Border.all(
                            color: Colors.grey.shade400,
                          ),
                        ),

                        child: Row(
                          children: [

                            Expanded(
                              child: Text(
                                option,
                                style: const TextStyle(
                                  fontSize: 18,
                                ),
                              ),
                            ),

                            if (answered &&
                                option ==
                                    currentStep
                                        .correctAnswer)
                              const Icon(
                                Icons.check_circle,
                                color: Colors.green,
                              ),

                            if (answered &&
                                option ==
                                    selectedAnswer &&
                                option !=
                                    currentStep
                                        .correctAnswer)
                              const Icon(
                                Icons.cancel,
                                color: Colors.red,
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),

                const SizedBox(height: 20),

                // EXPLANATION
                if (answered)
                  AnimatedContainer(

                    duration:
                    const Duration(milliseconds: 300),

                    width: double.infinity,

                    padding: const EdgeInsets.all(16),

                    decoration: BoxDecoration(
                      color: isCorrect
                          ? Colors.green.shade50
                          : Colors.red.shade50,

                      borderRadius:
                      BorderRadius.circular(16),
                    ),

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [

                        Text(
                          isCorrect
                              ? "Correct!"
                              : "Oops! Let's learn",

                          style: TextStyle(
                            fontSize: 20,
                            fontWeight:
                            FontWeight.bold,

                            color: isCorrect
                                ? Colors.green
                                : Colors.red,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          currentStep.explanation,
                          style: const TextStyle(
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),

        // NEXT BUTTON
        if (answered)
          SafeArea(
            top: false,
            child: SizedBox(
              width: double.infinity,

              child: ElevatedButton(

                onPressed: nextStep,

                style: ElevatedButton.styleFrom(
                  padding:
                  const EdgeInsets.symmetric(
                    vertical: 16,
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(14),
                  ),
                ),

                child: Text(
                  currentStepIndex ==
                      widget.session.steps.length - 1
                      ? "See Final Answer"
                      : "Next Step",

                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildFinalAnswer() {

    return SafeArea(
      child: Center(

        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment:
            MainAxisAlignment.center,

            children: [

              SizedBox(
                height: 220,
                width: 220,

                child: Stack(
                  alignment: Alignment.center,

                  children: [

                    // CONFETTI ANIMATION
                    Lottie.asset(
                      'assets/animations/Confetti.json',

                      repeat: true,
                      animate: true,
                      fit: BoxFit.contain,
                    ),

                    // TROPHY ICON
                    Container(
                      padding: const EdgeInsets.all(20),

                      decoration: BoxDecoration(
                        color: Colors.orange.shade50,
                        shape: BoxShape.circle,
                      ),

                      child: const Icon(
                        Icons.emoji_events,
                        color: Colors.orange,
                        size: 90,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Awesome!",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                "Final Answer:\n${widget.session.finalAnswer}",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                ),
              ),

              const SizedBox(height: 30),

              Text(
                "Score: $score / ${widget.session.steps.length}",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  style: ElevatedButton.styleFrom(
                    padding:
                    const EdgeInsets.symmetric(
                      vertical: 16,
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(14),
                    ),
                  ),

                  child: const Text(
                    "Done",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}