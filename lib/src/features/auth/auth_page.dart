import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'auth_controller.dart';
import 'login_state.dart';

class AuthPage extends StatefulWidget {
  final String title;

  const AuthPage({super.key, required this.title});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  late final AuthController controller;

  @override
  initState() {
    super.initState();
    controller = context.read();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ValueListenableBuilder(
            valueListenable: controller,
            builder: (context, state, child) {
              return switch (state) {
                LoginInitial() => InitialWidgetPage(
                  formKey: controller.formKey,
                ),

                LoginLoading() => CircularProgressIndicator(),
                LoginSuccess() => Text('Bem-vindo ${state.user.email}'),
                LoginError() => Text(state.message),
              };
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          controller.login('email', 'senha');
        },
      ),
    );
  }
}

class InitialWidgetPage extends StatelessWidget {
  const InitialWidgetPage({super.key, required this.formKey});

  final GlobalKey<FormState> formKey;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Form(
        key: formKey,
        child: Column(
          spacing: 8,
          children: [
            Text('Login'),
            TextField(
              decoration: InputDecoration(
                // hint: Text('Digite seu email'),
                labelText: ('Digite seu email'),

                border: OutlineInputBorder(),
              ),
            ),

            TextField(
              decoration: InputDecoration(
                // hint: Text('Digite sua senha'),
                labelText: ('Digite sua senha'),
                border: OutlineInputBorder(),
              ),
            ),
            Text('Informe seus dados'),
          ],
        ),
      ),
    );
  }
}
