import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:skilllsprints/controller/SkillController.dart';
import 'package:skilllsprints/controller/progressConroller.dart';
import 'package:skilllsprints/widgets/updateskillWidget/textfieldUpdateskill.dart';

import '../detailskillviewWidget/detailskillButton.dart';
class Textupdateskills extends StatelessWidget {
  final String title;
  final int completedHours;
  final int targetHours;
  final VoidCallback onPressed;
  TextEditingController textController = TextEditingController();

  Textupdateskills({super.key ,required this.completedHours , required this.textController  , required this.onPressed, required this.title , required this.targetHours});

  final progressController _progressController = Get.find<progressController>();
  final SkillController _skillController = Get.find<SkillController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text("Update Progress - ${title}", style: TextStyle(color: Colors.black , fontSize: 18 , fontWeight: FontWeight.w600 ,),),
          SizedBox(height: 10,) ,
          Text("Current : ${completedHours} / ${targetHours}" , style: TextStyle(color: Colors.black26 ),)  ,


          SizedBox(height: 20,) ,

          Text("add hours" , style: TextStyle(color: Colors.black , fontWeight: FontWeight.w400 , fontSize: 18),) ,
          SizedBox(height: 12,) ,

          Textfieldupdateskill(mainController: textController, add: "$completedHours",),

          SizedBox(height: 20,),
          Detailskillbutton(textColor: Colors.white, onPressed: onPressed, color: Colors.blue.shade800, title: "Save") ,
          SizedBox(height: 20,),
          Detailskillbutton(textColor: Colors.grey, onPressed: (){
            Get.back();
          }, color: Colors.white, title: "Cancel")

        ],
      ),
    );
  }
}
