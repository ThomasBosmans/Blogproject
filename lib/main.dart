import 'package:flutter/material.dart';
import 'package:frontend/pages/login_page.dart';
import 'package:frontend/service/auth_service.dart';
import 'package:frontend/service/blog_service.dart';
import 'package:frontend/theme/app_theme.dart';
import 'package:frontend/viewmodels/blog_viewmodel.dart';
import 'package:frontend/viewmodels/login_viewmodel.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  MainApp({super.key});

  final _authService = AuthService();
  final _blogService = BlogService();

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<AuthService>.value(value: _authService),
        ChangeNotifierProvider(create: (_) => LoginViewModel(_authService)),
        ChangeNotifierProvider(create: (_) => BlogViewModel(_authService, _blogService)),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: appTheme,
        home: const LoginPage(),
      ),
    );
  }
}
