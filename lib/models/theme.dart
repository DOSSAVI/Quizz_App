class ThemeQuiz {
  final String id;
  final String title;
  final String phaseId;
  final bool completed;

  ThemeQuiz({
    required this.id,
    required this.title,
    required this.phaseId,
    this.completed = false,
  });

  factory ThemeQuiz.fromJson(Map<String, dynamic> json) {
    return ThemeQuiz(
      id: json['id'],
      title: json['title'],
      phaseId: json['phaseId'],
      completed: json['completed'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'phaseId': phaseId,
      'completed': completed,
    };
  }
}