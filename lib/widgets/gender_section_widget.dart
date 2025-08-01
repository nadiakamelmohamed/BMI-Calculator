import 'package:flutter/cupertino.dart';

class GenderSectionWidget extends StatelessWidget {
  String title;
  String path;
  bool isMale;
  void Function()? onTap;

  GenderSectionWidget({super.key,required this.title,required this.path,this.onTap,required this.isMale});

  @override
  Widget build(BuildContext context) {
    return   Expanded(
      child:GestureDetector(
        onTap: onTap,
        child:Container(
          margin: EdgeInsets.symmetric(horizontal: 9),
          padding: EdgeInsets.only(
            left: 30,
            right: 20,
            top: 24,
            bottom: 17,
          ),
          decoration: BoxDecoration(
            color: isMale ? Color(0xff24263B):Color(0xff333244),
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          width:155,
          height:180 ,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [

              Image.asset(path,
                width: 96,
                height: 96,),
              SizedBox(height: 14,),
              Text('$title',style: TextStyle(
                color: Color(0xff8B8C9E),
                fontSize: 20,
                fontWeight: FontWeight.w400,
              ),),
            ],
          ),
        )));
  }
}
