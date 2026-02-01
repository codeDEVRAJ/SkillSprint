import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:skilllsprints/controller/SkillController.dart';
import 'package:skilllsprints/controller/progressConroller.dart';
import 'package:skilllsprints/model/skillModel.dart';
import 'package:skilllsprints/routes/routesName.dart';
import 'package:skilllsprints/widgets/detailskillviewWidget/circularprogress.dart';
import 'package:skilllsprints/widgets/detailskillviewWidget/detailskillButton.dart';
import 'package:skilllsprints/widgets/detailskillviewWidget/statusDetail.dart';
import 'package:skilllsprints/widgets/updateskillWidget/textUpdateskills.dart';
class Detailskillviewscreen extends StatelessWidget {
   Detailskillviewscreen({super.key});

  final progressController _progressController = Get.find<progressController>();
  final SkillController _skillController = Get.find<SkillController>();
  final TextEditingController textController = TextEditingController();
  final Skill skill = Get.arguments;

  @override
  Widget build(BuildContext context) {

    double getPercentage() {
      return  _skillController.percentage(skill.completedHours , skill.targetHours );
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Get.back();
        }, icon:Icon( Icons.arrow_back_ios_new ,),),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
        
              const SizedBox(height: 20),
        
              Text(
               skill.title,
                style: TextStyle(
                  color: _progressController.drk.value ? Colors.white : Colors.black,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
        
              const SizedBox(height: 30),
        /// here is the issue ///
          Circularprogress(percent: getPercentage() ),
        
              const SizedBox(height: 20),
        
              Statusdetail(targetHours: skill.targetHours, completeHours : skill.completedHours),
        /// here is the issue ///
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
        
                              Textupdateskills(completedHours: skill.completedHours,
                                  title: skill.title,
                                  targetHours: skill.targetHours ,
                                textController: textController,
                                onPressed: () {
                                  if (textController.text
                                      .trim()
                                      .isEmpty) {
                                    GetSnackBar(title: "Invalid number",
                                      snackPosition: SnackPosition.TOP,
                                      duration: Duration(seconds: 2),
                                      message: "Please enter a valid number",);
                                    return;
                                  } else {
                                    _skillController.addProgress(skill,
                                        int.parse(textController.text.trim()));
                                    Get.back();
                                    Get.back();
                                  }
                                }
                              ),
        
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
                  Get.toNamed(
                      RouteName.getEditSkillPage() ,
                      arguments: skill
                  );
                },
                textColor: Colors.deepPurpleAccent,
                color: Colors.white,
                title: "Edit Skill",
                borderColor: Colors.deepPurpleAccent,
              ),
            ],
          ),
        ),
      ),

    );
  }
}
