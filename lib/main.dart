import 'package:flutter/material.dart';
import 'package:moin_practice/home_screen.dart';
import 'package:moin_practice/splash_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: const SplashScreen(),
      //initialRoute: Home.id,
      //routes: {
      //Home.id: (context) => Home(),

      //},
    );
  }
}
