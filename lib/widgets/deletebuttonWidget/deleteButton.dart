import 'package:flutter/material.dart';
class Deletebutton extends StatelessWidget {
  final String title;
  final Color color;
  final Color textColor;
  final VoidCallback onPressed;

  const Deletebutton({super.key , required this.color , required this.textColor , required this.title , required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.width/8,
      width: MediaQuery.of(context).size.width/3,
      child: ElevatedButton(onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)) ,
            backgroundColor: color
          ),
          child: Text(title , style: TextStyle(color: textColor , fontWeight: FontWeight.w500 , fontSize: 20),)),
    );
  }
}
