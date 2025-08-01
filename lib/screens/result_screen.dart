import 'dart:math';

import 'package:bmi/screens/home_screen.dart';
import 'package:flutter/material.dart';
import '../widgets/app_bar_widget.dart';


class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});



  @override
  Widget build(BuildContext context) {
    var BMI = ModalRoute
        .of(context)
        ?.settings
        .arguments as BMIData;
    double bmi = (BMI.weight / pow(BMI.height / 100, 2));
    return Scaffold(
      backgroundColor: Color(0xff1C2135),
      appBar: AppBarWidget(),

      body: Expanded(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            children: [
              SizedBox(height: 10,),
              Text("Your Result", style: TextStyle(
                fontSize: 48,
                color: Color(0xffFFFFFF),
                fontWeight: FontWeight.bold,

              ),),
              Container(
                width: 350,
                height: 450,
                alignment: Alignment.center,
                margin: EdgeInsets.symmetric(vertical: 20),
                // padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Color(0xff333244),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  spacing: 20,
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text("${calculateBMI(bmi: bmi)}", style: TextStyle(
                      fontSize: 20,
                      color: Color(0xffFFFFFF),
                      fontWeight: FontWeight.bold,
                    ),),

                    Text("${bmi.toStringAsFixed(2)}", style: TextStyle(
                      fontSize: 64,
                      color: Color(0xffFFFFFF),
                      fontWeight: FontWeight.bold,
                    ),),

                    Text("You Have a Normal Body Weight."
                      , style: TextStyle(
                        fontSize: 16,
                        color: Color(0xff8B8C9E),
                        fontWeight: FontWeight.w400,
                      ),),

                    Text("Good Job."
                      , style: TextStyle(
                        fontSize: 16,
                        color: Color(0xff8B8C9E),
                        fontWeight: FontWeight.w400,
                      ),),
                  ],
                ),
              ),
            ],
          ),
        ),

      ),
      bottomNavigationBar: Expanded(child: MaterialButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        minWidth: 360,
        height: 90,
        color: Color(0xffE83D67),
        child: Text("Re-Calculate", style: TextStyle(
          color: Color(0xffFFFFFF),
          fontSize: 32,
          fontWeight: FontWeight.w700,
        ),
        ),
      ),),

    );
  }
}

String calculateBMI({bmi}) {
  if (bmi < 18.5)
    return ("UberWeight");

  else if (bmi < 25)
    return ("Normal Weight");

  else if (bmi < 30)
    return ("Over Weight");

  else if (bmi < 35)
    return ("Class I");

  else if (bmi < 40)
    return ("Class II");

  else {
    return ("Class III");
  }
}



