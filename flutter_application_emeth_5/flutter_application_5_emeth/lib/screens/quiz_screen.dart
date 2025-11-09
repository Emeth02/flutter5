import 'package:flutter/material.dart';
import '../models/quiz_model.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late QuizData quizData;
  int currentQuestionIndex = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    quizData = ModalRoute.of(context)!.settings.arguments as QuizData;
  }

  void _selectAnswer(int answerIndex) {
    setState(() {
      quizData.userAnswers[currentQuestionIndex] = answerIndex;
    });
  }

  void _nextQuestion() {
    if (currentQuestionIndex < quizData.questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
      });
    } else {
      _finishQuiz();
    }
  }

  void _finishQuiz() {
    quizData.calculateScore();
    Navigator.pushReplacementNamed(
      context,
      '/scoreboard',
      arguments: quizData,
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = quizData.questions[currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text('Question ${currentQuestionIndex + 1}/${quizData.questions.length}'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              question.question,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ...question.options.asMap().entries.map((entry) {
              int index = entry.key;
              String option = entry.value;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: ElevatedButton(
                  onPressed: () => _selectAnswer(index),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: quizData.userAnswers[currentQuestionIndex] == index
                        ? Colors.blueAccent
                        : Colors.grey[300],
                    foregroundColor: quizData.userAnswers[currentQuestionIndex] == index
                        ? Colors.white
                        : Colors.black,
                  ),
                  child: Text(option),
                ),
              );
            }),
            const Spacer(),
            ElevatedButton(
              onPressed: quizData.userAnswers[currentQuestionIndex] != -1 ? _nextQuestion : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: Text(
                currentQuestionIndex < quizData.questions.length - 1 ? 'Next' : 'Finish',
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
