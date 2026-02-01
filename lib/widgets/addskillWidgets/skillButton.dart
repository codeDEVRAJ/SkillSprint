import 'package:flutter/material.dart';
import 'package:skilllsprints/controller/SkillController.dart';
import 'package:get/get.dart';
class Skillbutton extends StatelessWidget {
  final VoidCallback onPressed;
  Skillbutton({super.key , required this.onPressed});
final SkillController _skillController = Get.put(SkillController());
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height/16,
      width: MediaQuery.of(context).size.width,
      child: ElevatedButton(onPressed: onPressed,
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
