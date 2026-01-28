import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:skilllsprints/controller/progressConroller.dart';
import 'package:skilllsprints/routes/routesName.dart';
import 'package:skilllsprints/widgets/detailskillviewWidget/circularprogress.dart';
import 'package:skilllsprints/widgets/detailskillviewWidget/detailskillButton.dart';
import 'package:skilllsprints/widgets/detailskillviewWidget/statusDetail.dart';
import 'package:skilllsprints/widgets/updateskillWidget/textUpdateskills.dart';
class Detailskillviewscreen extends StatelessWidget {
   Detailskillviewscreen({super.key});

  final progressController _progressController = Get.put(progressController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Get.back();
        }, icon:Icon( Icons.arrow_back_ios_new ,),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            const SizedBox(height: 20),

            Text(
              "Learn Touch Typing",
              style: TextStyle(
                color: _progressController.drk.value ? Colors.white : Colors.black,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 30),

            Circularprogress(),

            const SizedBox(height: 20),

            Statusdetail(),

            const SizedBox(height: 40),

            Detailskillbutton(
              onPressed: () {
                Get.bottomSheet(
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [

                            Textupdateskills(),

                            SizedBox(height: 20),

                          ],
                        ),
                      ),
                    ),
                  ),  isScrollControlled: true,
                  backgroundColor: Colors.white,
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                );
              },
              textColor: Colors.white,
              color: Colors.deepPurpleAccent,
              title: "Update Progress",
            ),

            const SizedBox(height: 10),

            Detailskillbutton(
              onPressed: () {
                Get.toNamed(RouteName.getEditSkillPage());
              },
              textColor: Colors.deepPurpleAccent,
              color: Colors.white,
              title: "Edit Skill",
              borderColor: Colors.deepPurpleAccent,
            ),
          ],
        ),
      ),

    );
  }
}
