import 'package:flutter/material.dart';
class Textfieldupdateskill extends StatelessWidget {
  const Textfieldupdateskill({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: "e.g. 25" ,
        hintStyle: TextStyle(color: Colors.black38 , fontSize: 24) ,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12) ,
          borderSide: BorderSide(
              color: Colors.black38 ,
              width: 1
          ) ,
        ),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12) ,
            borderSide: BorderSide(
                color: Colors.black ,
                width: 2
            )
        ) ,

      ),
    ) ;
  }
}
