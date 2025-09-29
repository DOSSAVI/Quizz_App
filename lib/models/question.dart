class Question {
  final String id;
  final String themeId;
  final String text;
  final List<String> options;
  final int correctIndex;
  final int points;
  bool answered;

  Question({
    required this.id,
    required this.themeId,
    required this.text,
    required this.options,
    required this.correctIndex,
    required this.points,
    this.answered = false,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      themeId: json['themeId'],
      text: json['text'],
      options: List<String>.from(json['options']),
      correctIndex: json['correctIndex'],
      points: json['points'],
      answered: json['answered'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'themeId': themeId,
      'text': text,
      'options': options,
      'correctIndex': correctIndex,
      'points': points,
      'answered': answered,
    };
  }
}