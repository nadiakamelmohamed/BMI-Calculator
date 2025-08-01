import 'package:flutter/material.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {

  AppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF24263B),
      centerTitle:true,
      title: Text(
          
        'BMI Calculator',
        style: TextStyle(
          color: Color(0xFFFFFFFF),
          fontWeight: FontWeight.w500,
        ),
      ),
      elevation: 10,
    );
  }

  @override
  Size get preferredSize => Size(double.infinity, 50);
}
