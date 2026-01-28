import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:skilllsprints/controller/progressConroller.dart';
class Statusdetail extends StatelessWidget {
   Statusdetail({super.key});
  final progressController _progressController = Get.find<progressController>();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Container( child: Obx(()=>
        Column(
          children: [
            Text("Current ${_progressController.current.value} / Target : ${_progressController.target.value} Hours" , style: TextStyle(color: _progressController.drk.value ? Colors.white : Colors.black45,
                fontWeight: FontWeight.w500 , fontSize: 20 ),) ,
            SizedBox(height: 10,) ,
            Text("69 Days streak" , style: TextStyle(color: _progressController.drk.value ? Colors.white : Colors.black38, fontSize: 18 , fontWeight: FontWeight.w400),) ,

          ],
        )
        ),
      ),
    );
  }
}
