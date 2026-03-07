import 'dart:async'as async;
//import 'dart:nativewrappers/_internal/vm/lib/async_patch.dart';

import 'package:flutter/material.dart';
import 'package:moin_practice/Login_screen.dart';
import 'package:moin_practice/home_screen.dart';
import 'package:moin_practice/student%20screen.dart';
import 'package:moin_practice/teacher_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    isiLogin();
  }

  void isiLogin() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    bool isLogin = sp.getBool('isLogin') ?? false;
    String userType = sp.getString('userType') ?? '';
    if (isLogin) {
      if (userType == 'student') {
        async.Timer(const Duration(seconds: 3), () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => StudentScreen()));
            });
      } else if (userType == 'teacher'){
        async.Timer(const Duration(seconds: 3), () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => TeacherScreen()));
        });}

    else{
        async.Timer(const Duration(seconds: 3), () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => HomeScreen()));
        });
      }}
else {
      async.Timer(const Duration(seconds: 3), () {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => LoginScreen()));
        });}}

    @override
        Widget build(BuildContext context)  {
          return Scaffold(

            body: Image(
                height: double.infinity,
                fit: BoxFit.fitHeight,
                image: NetworkImage(
                    'https://images.pexels.com/photos/34498321/pexels-photo-34498321.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1')),
                );
        }}

