import 'package:flutter/material.dart';
import 'package:quiz_app/core/router/routes.dart';
import 'package:quiz_app/features/question/ui/question_screen.dart';
import 'package:quiz_app/features/result/ui/result_screen.dart';
import 'package:quiz_app/features/splash/ui/splash_screen.dart';

class AppRouter {
  Map<String, Widget Function(BuildContext)> appRoutes = {
    Routes.result.name: (BuildContext context) => ResultScreen(),
    Routes.splash.name: (BuildContext context) => SplashScreen(),
    Routes.question.name: (BuildContext context) => QuestionScreen(),
  };
}
