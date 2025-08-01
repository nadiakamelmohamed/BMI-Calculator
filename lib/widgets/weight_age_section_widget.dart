import 'package:flutter/material.dart';

class WeightAgeSectionWidget extends StatelessWidget {

   WeightAgeSectionWidget({super.key,
  required this.title,
  required this.value,
 this.add,
this.remove});

  String title;
  int value;
  void Function()?  add;
  void Function()? remove;

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child:Container(
          margin: EdgeInsets.symmetric(horizontal: 9,vertical: 15),
          width: 155,
          height: 200,
          decoration: BoxDecoration(
            color:Color(0xff24263B),
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          child: Column(
            children: [

              Text(title,style:TextStyle(
                color: Color(0xff8B8C9E),
                fontSize: 20,
                fontWeight: FontWeight.w400,
              )),

              Text(value.toString(),style:TextStyle(
                color: Color(0xffFFFFFF),
                fontSize: 40,
                fontWeight: FontWeight.bold,
              )),

              Expanded(child:
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 20,
                children: [
                  FloatingActionButton(onPressed: remove,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(50)),
                    ),
                    child:Text('-',style: TextStyle(
                      color:Colors.white,
                      fontSize: 40,
                    ),),
                    backgroundColor: Color(0xff888C9E),
                  ),

                  FloatingActionButton(onPressed: add,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(50)),
                    ),
                    child:Text('+',style: TextStyle(
                      color:Colors.white,
                      fontSize: 40,
                    ),
                    ),
                    backgroundColor:Color(0xff888C9E),
                  ),
                ],
              )),
            ],
          ),
        ));
  }
}
