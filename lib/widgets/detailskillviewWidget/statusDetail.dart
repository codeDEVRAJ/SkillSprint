import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:skilllsprints/controller/SkillController.dart';
import 'package:skilllsprints/controller/progressConroller.dart';
import 'package:skilllsprints/model/skillModel.dart';
class Statusdetail extends StatelessWidget {
  final int targetHours;
  final double percent;
   Statusdetail({super.key , required this.targetHours , required this.percent});
  final progressController _progressController = Get.find<progressController>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Container( child: Obx(()=>
        Column(
          children: [
            Text("Current $percent / Target : ${targetHours} Hours" , style: TextStyle(color: _progressController.drk.value ? Colors.white : Colors.black45,
                fontWeight: FontWeight.w500 , fontSize: 20 ),) ,
            SizedBox(height: 10,) ,
            Text("Grind Buddy , You Will Make It One Day" , style: TextStyle(color: _progressController.drk.value ? Colors.white : Colors.black38, fontSize: 18 , fontWeight: FontWeight.w400),) ,

          ],
        )
        ),
      ),
    );
  }
}
