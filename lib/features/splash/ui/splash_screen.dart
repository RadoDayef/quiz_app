import 'package:flutter/material.dart';
import 'package:quiz_app/core/router/routes.dart';
import 'package:quiz_app/features/question/ui/question_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 5), () {
      Navigator.of(context).pushReplacementNamed(Routes.question.name);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Image.asset("assets/images/splash_logo.png"), CircularProgressIndicator()]),
        ),
      ),
    );
  }
}
