import 'package:bmi/screens/home_screen.dart';
import 'package:bmi/screens/result_screen.dart';
import 'package:flutter/material.dart';

void main()
{
  runApp(BMI());
}

class BMI extends StatelessWidget {
  const BMI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //home:HomeScreen(),
      initialRoute: 'HomeScreen',
      routes: {
        'HomeScreen':(context)=>HomeScreen(),
        'ResultScreen':(context)=>ResultScreen(),
      },
    );
  }
}