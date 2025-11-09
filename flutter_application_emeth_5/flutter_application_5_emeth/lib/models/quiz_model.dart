class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctAnswerIndex;

  QuizQuestion({
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
  });
}

class QuizData {
  final List<QuizQuestion> questions;
  final List<int> userAnswers;
  int score = 0;

  QuizData({required this.questions, required this.userAnswers});

  void calculateScore() {
    score = 0;
    for (int i = 0; i < questions.length; i++) {
      if (userAnswers[i] == questions[i].correctAnswerIndex) {
        score++;
      }
    }
  }
}
