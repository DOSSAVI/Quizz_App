class User {
  final String email;
  final String name;
  final Map<String, int> pointsByPhase;

  User({
    required this.email,
    required this.name,
    required this.pointsByPhase,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      email: json['email'],
      name: json['name'],
      pointsByPhase: Map<String, int>.from(json['pointsByPhase']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'name': name,
      'pointsByPhase': pointsByPhase,
    };
  }
}