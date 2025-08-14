class User {
  final String id;
  final String name;
  final String email;

  User({required this.id, required this.name, required this.email});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id']['value'] as String,
      name: json['name']['value'] as String,
      email: json['email']['value'] as String,
    );
  }
}
