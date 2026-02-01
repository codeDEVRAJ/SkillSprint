import 'package:flutter/material.dart';
class Textfieldupdateskill extends StatelessWidget {
  final String add;
   TextEditingController mainController = TextEditingController();
   Textfieldupdateskill({super.key , required this.add , required this.mainController});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: mainController,
      decoration: InputDecoration(
        hintText: "$add" ,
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
