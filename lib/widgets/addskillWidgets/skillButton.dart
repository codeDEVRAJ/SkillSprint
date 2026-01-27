import 'package:flutter/material.dart';
class Skillbutton extends StatelessWidget {
  const Skillbutton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height/16,
      width: MediaQuery.of(context).size.width,
      child: ElevatedButton(onPressed: (){},
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue.shade400,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12) ,
            ),


          ),
          child: Text("Save Skill" ,
            style: TextStyle(
            color: Colors.white ,
            fontSize: 22 ,

          ),)),
    );
  }
}
