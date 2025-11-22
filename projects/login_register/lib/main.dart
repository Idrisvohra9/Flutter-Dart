import 'package:flutter/material.dart';
import 'package:login_register/screens/forgot_pass_screen.dart';
import 'package:login_register/screens/login_screen.dart';
import 'package:login_register/screens/sign_up_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        "/sign-up": (context) => const SignUpScreen(),
        "/forgot-pass": (context) => const ForgotPassScreen(),
      },
      debugShowCheckedModeBanner: false,
      home: const Scaffold(
        backgroundColor: Colors.white,
        body: LoginScreen()
      ),
    );
  }
}
