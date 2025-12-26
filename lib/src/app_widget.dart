import 'package:flutter/material.dart';

import 'features/auth/auth_page.dart';
import 'core/theme/theme_config.dart';

class AppWidget extends StatelessWidget {
  const AppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeConfig.theme,
      home: const AuthPage(title: 'Flutter Demo Home Page'),
    );
  }
}
