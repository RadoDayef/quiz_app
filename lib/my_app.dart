import 'package:flutter/material.dart';
import 'package:quiz_app/core/router/router.dart';
import 'package:quiz_app/features/question/ui/question_screen.dart';
import 'package:quiz_app/features/result/ui/result_screen.dart';
import 'package:quiz_app/features/splash/ui/splash_screen.dart';

import 'core/router/routes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Quiz App",
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: AppBarTheme(backgroundColor: Colors.black),
      ),
      routes: AppRouter().appRoutes,
      initialRoute: Routes.splash.name,
    );
  }
}
