import 'package:flutter/material.dart';
import 'package:simple_coffee_app/auth/LoginScreen.dart';
import 'package:simple_coffee_app/auth/authGate.dart';
import 'package:simple_coffee_app/main.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 1), (){
      Navigator.push(
        context, MaterialPageRoute(
          builder:(context) => AuthGate(),));
    });
    super.initState();
  }

//Coffee, Art, Music

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Image(image: AssetImage('assets/image/splash.png')
        ),
      )
    );
  }
}