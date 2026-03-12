class Evaluation {
  final String teacherName;
  final Map<String, int> scores; // question -> rating
  final String? comments;
  final DateTime createdAt;

  Evaluation({
    required this.teacherName,
    required this.scores,
    this.comments,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  double get averageScore {
    if (scores.isEmpty) return 0;
    final total = scores.values.fold<int>(0, (sum, v) => sum + v);
    return total / scores.length;
  }
}
