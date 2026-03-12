import '../models/evaluation.dart';

class EvaluationRepository {
  EvaluationRepository._internal();

  static final EvaluationRepository _instance =
      EvaluationRepository._internal();

  factory EvaluationRepository() => _instance;

  final List<Evaluation> _evaluations = [];

  void addEvaluation(Evaluation evaluation) {
    _evaluations.add(evaluation);
  }

  List<Evaluation> get allEvaluations => List.unmodifiable(_evaluations);

  /// Returns teacherName -> averageScore
  Map<String, double> averageScorePerTeacher() {
    final Map<String, List<double>> temp = {};

    for (final eval in _evaluations) {
      temp.putIfAbsent(eval.teacherName, () => []);
      temp[eval.teacherName]!.add(eval.averageScore);
    }

    final Map<String, double> result = {};
    temp.forEach((teacher, scores) {
      final total = scores.fold<double>(0, (sum, v) => sum + v);
      result[teacher] = scores.isEmpty ? 0 : total / scores.length;
    });

    return result;
  }

  int evaluationCountForTeacher(String teacherName) {
    return _evaluations
        .where((evaluation) => evaluation.teacherName == teacherName)
        .length;
  }
}
