import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:skilllsprints/controller/progressConroller.dart';
class Circularprogress extends StatelessWidget {
  Circularprogress({super.key});

  final progressController _progressController = Get.find<progressController>();

  @override
  Widget build(BuildContext context) {
    return
      Padding(
        padding: const EdgeInsets.all(15.0),
        child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(MediaQuery.of(context).size.width/4),
              border: Border.all(
                  color: Colors.black12
              )
          ),
          child: Material(
            shape: CircleBorder(),
            shadowColor: Colors.black54,
            elevation: 3,
            child: CircleAvatar(
              backgroundColor: CupertinoColors.white,
              radius: MediaQuery.of(context).size.width/4,
              child:Obx(()=> Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      height: MediaQuery.of(context).size.height/6,
                      width: MediaQuery.of(context).size.height/6,
                      child: CircularProgressIndicator(
                        strokeWidth: 16,
                        value: _progressController.progress,
                        valueColor: AlwaysStoppedAnimation(
                          Colors.greenAccent.shade200,
                        ),
                        backgroundColor: Colors.grey.shade300,
                      ),
                    ),
                    Text("${(_progressController.progress * 100).toInt()}%" , style: TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    )
                  ]
              ),
              )
            ),
          ),
        ),
      );
  }
}
