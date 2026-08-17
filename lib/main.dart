import 'package:flutter/material.dart';
import 'package:quizapp/screens/homeScreen.dart';
import 'package:quizapp/screens/score_Screen.dart';
import 'package:quizapp/screens/splashScreen.dart';
import 'package:quizapp/utils/app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute:AppRoutes.splashscreen,
      routes: {
        AppRoutes.scoreScreen:(context) =>ScoreScreen() ,
        AppRoutes.splashscreen:(context) =>SplashScreen() ,
        AppRoutes.homescreen:(context) =>HomeScreen() ,


        },
    );
  }
}

