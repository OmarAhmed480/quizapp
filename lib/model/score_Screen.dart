import 'package:quizapp/model/question.dart';

class AnswerResult {
  final Question question;
  final String userAnswer;
  final String correctAnswer;

  AnswerResult({
    required this.question,
    required this.userAnswer,
    required this.correctAnswer,

  });
 static List<AnswerResult> answers = [];
}