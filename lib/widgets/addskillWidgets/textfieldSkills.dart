import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class Textfieldskills extends StatelessWidget {
  final TextEditingController controller;
  final String title;
   Textfieldskills({super.key , required this.controller , required this.title});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: title ,
        hintStyle: TextStyle(
          color: Colors.black38 ,
          fontSize: 24
        ),
        filled: true ,
        fillColor: CupertinoColors.white,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12) ,
          borderSide: BorderSide(
            color: Colors.black,
            width: 0.4
          )
        ) ,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10) ,
          borderSide: BorderSide(
            color: Colors.deepPurple ,
            width: 2
          ),
        )

      ),
    );
  }
}
