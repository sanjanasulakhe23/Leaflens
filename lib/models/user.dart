class User {
  final int? id;
  final String username;
  final String password;
  final String language;

  User({this.id, required this.username, required this.password, required this.language});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'password': password,
      'language': language,
    };
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      username: map['username'],
      password: map['password'],
      language: map['language'],
    );
  }
} 