import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app_widget.dart';
import '../features/auth/auth_controller.dart';
import '../features/auth/auth_repository.dart';

class AppProvider extends StatelessWidget {
  const AppProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<AuthRepository>(
          create: (BuildContext context) => AuthRepository(),
        ),
        ChangeNotifierProvider(
          create: (context) => AuthController(context.read<AuthRepository>()),
        ),
      ],
      child: const AppWidget(),
    );
  }
}
