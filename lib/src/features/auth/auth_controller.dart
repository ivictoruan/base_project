import 'package:flutter/material.dart';

import 'auth_repository.dart';
import 'login_state.dart';

/// Controlador responsável pela lógica de login.
class AuthController extends ValueNotifier<LoginState> {
  final AuthRepository _repository;

  AuthController(this._repository) : super(LoginInitial());

  final formKey = GlobalKey<FormState>();

  Future<void> login(String email, String password) async {
    if (formKey.currentState?.validate() ?? false) return;
    value = LoginLoading();

    try {
      final user = await _repository.authenticate(email, password);
      if (user != null) {
        value = LoginSuccess(user);
      } else {
        value = LoginError('Credenciais inválidas');
      }
    } catch (e) {
      value = LoginError('Erro interno');
    }
  }
}
