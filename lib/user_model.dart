// Konsep OOP: Class dan Constructor untuk memodelkan data user.
class User {
  final int id;
  final String name;
  final String username;
  final String email;

  // Constructor
  User({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
  });

  // Constructor factory method untuk membuat objek User dari Map (JSON).
  // Dart Collection: Menggunakan Map.
  factory User.fromJson(Map<String, dynamic> json) {
    // Dart Fundamental: Tipe data (int, String)
    return User(
      id: json['id'] as int,
      name: json['name'] as String,
      username: json['username'] as String,
      email: json['email'] as String,
    );
  }
}