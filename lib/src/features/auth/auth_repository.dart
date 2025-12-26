import 'user.dart';

class AuthRepository {

  /// [Por exemplo]
  Future<User?> authenticate(String email, String password) async {
    final response = {'id': '123', 'email': email};
    return User.fromMap(response);
  }
}
