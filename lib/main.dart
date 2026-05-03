import 'package:flutter/material.dart';
import 'package:grabber/Screens/home.dart';
import 'package:grabber/Screens/logo.dart';

void main() {
  runApp(const fruit());
}

class fruit extends StatelessWidget {
  const fruit({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: logo(),



    );
  }
}

