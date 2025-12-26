/// Modelo de representação do usuário na aplicação.
class User {
  final String id;
  final String email;

  User({required this.id, required this.email});

  /// Factory para criação segura a partir de Map.
  factory User.fromMap(Map<String, dynamic> map) {
    return User(id: map['id'] ?? '', email: map['email'] ?? '');
  }
}
