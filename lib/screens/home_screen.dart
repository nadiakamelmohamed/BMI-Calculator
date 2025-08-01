import 'package:bmi/widgets/app_bar_widget.dart';
import 'package:bmi/widgets/gender_section_widget.dart';
import 'package:bmi/widgets/weight_age_section_widget.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double rating=0.0;
  bool isMale=true;

  int weight=0;
  int age=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xff1C2135),
        appBar: AppBarWidget(),
        body: Padding(padding:EdgeInsets.all(10),
        child:Expanded(child: Column(
                    children: [
                      Expanded(child:Row(
                        children: [
                          GenderSectionWidget(title: "Male",path: 'assete/image/male.jpg',
                          isMale: isMale,
                            onTap: (){
                            isMale=true;
                            setState(() {

                            });

                            },),
                          GenderSectionWidget(title: "Female",path: 'assete/image/female.jpg',
                          isMale: !isMale,
                          onTap: (){
                            isMale=false;
                            setState(() {

                            });

                          },),
                        ],
                      )
                      ),


                      Expanded(child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 9,vertical: 13),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          color: Color(0xff333244),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisSize:MainAxisSize.max,
                          children: [
                            Text("Height",style:TextStyle(
                              color: Color(0xff8B8C9E),
                              fontSize: 20,
                              fontWeight: FontWeight.w400,
                            )),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              textBaseline: TextBaseline.alphabetic,
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              children: [
                                Text("${rating.round().toString()}",style:TextStyle(
                                  color: Color(0xffFFFFFF),
                                  fontSize: 40,
                                  fontWeight: FontWeight.bold,
                                )),

                                Text("cm",style:TextStyle(
                                  color: Color(0xffFFFFFF),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                )),
                              ],
                            ),


                            Slider(value: rating,
                                min:0,
                                max: 200,
                                activeColor:Color(0xffE83D67),
                                label: "$rating",
                                onChanged: (val){
                              setState(() {
                                  rating=val;
                              });
                                })
                          ],
                        ),
                      ) ),

                      Expanded(child: Row(
                        children: [
                         WeightAgeSectionWidget(title: "Weight",
                           value:weight,
                         add: (){
                           weight++;
                           setState(() {});
                         },
                         remove: (){
                           weight--;
                           setState(() {});
                         },),
                          WeightAgeSectionWidget(title: "Age",
                            value: age,
                            add: (){

                              age++;
                              setState(() {});

                            },

                            remove: (){

                                age--;
                              setState(() {

                              });
                            },
                          ),
                        ],
                      )),

                    ]
                ),


        )),
      bottomNavigationBar: Expanded(child: MaterialButton(
        onPressed:()
        {
          Navigator.of(context).pushNamed('ResultScreen',arguments: BMIData(height: rating.round().toInt(), weight: weight, age: age, gender: isMale));
        },
        minWidth: 360,
        height: 100,
        color:Color(0xffE83D67),
        child: Text("Calculate",style: TextStyle(
          color: Color(0xffFFFFFF),
          fontSize: 32,
          fontWeight: FontWeight.w700,
        ),
        ),
      ),),
    );
  }
}

class BMIData
{
  int height=0;
  bool gender=true;
  int weight=0;
  int age=0;

  BMIData(
  {
    required this.height,
    required this.weight,
    required this.age,
    required this.gender

   }
      );



}
