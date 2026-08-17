class ScoreResult {
  final int correct;
  final int wrong;
  final double percent;
  final String grade;

  ScoreResult({
    required this.correct,
    required this.wrong,
    required this.percent,
    required this.grade,
  });
}