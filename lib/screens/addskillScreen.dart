import 'package:flutter/material.dart';
import 'package:skilllsprints/controller/SkillController.dart';
import 'package:skilllsprints/controller/progressConroller.dart';
import 'package:skilllsprints/routes/routesName.dart';
import 'package:skilllsprints/widgets/addskillWidgets/skillButton.dart';
import 'package:skilllsprints/widgets/addskillWidgets/textfieldSkills.dart';
import 'package:get/get.dart';
class Addskillscreen extends StatelessWidget {
   Addskillscreen({super.key});
final progressController _progressController = Get.find<progressController>();
final SkillController _skillController = Get.find<SkillController>();
  @override
  Widget build(BuildContext context) {
    TextEditingController skillController = TextEditingController();
    TextEditingController hoursController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Text("Add Skill" , style: TextStyle(
            color: _progressController.drk.value ? Colors.white : Colors.black, fontWeight: FontWeight.bold , fontSize: 24),),
        centerTitle: true,
        elevation: 4,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Skill Name" , style: TextStyle(    color: _progressController.drk.value ? Colors.white : Colors.black,
                      fontSize: 24 , fontWeight: FontWeight.w500),),
                  SizedBox(height: 20,) ,
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Textfieldskills(controller: skillController , title: "e.g. Master Python",),
                  ) ,
                ],
              ) ,
              SizedBox(height: 10,) ,

              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Target" , style: TextStyle(    color: _progressController.drk.value ? Colors.white : Colors.black,
                      fontWeight: FontWeight.w500 , fontSize: 24),) ,
                  SizedBox(height: 20,) ,
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Textfieldskills(controller: hoursController , title: "e.g 100 hours",),
                  )
                ],
              ),

              SizedBox(height: 40,) ,
                  Skillbutton(onPressed: (){
                    if(skillController.text.trim().isEmpty || hoursController.text.trim().isEmpty){
                      GetSnackBar(
                        title: "Invalid fields",
                        message: "Fill all the fields",
                        duration: Duration(seconds: 3),
                        snackPosition: SnackPosition.TOP,

                      );
                    }else{
                      _skillController.insertSkills(skillController.text.trim(), int.parse(hoursController.text.trim()), 0, DateTime.now().toIso8601String());
                      Get.offNamed(RouteName.getHomePage());
                    }
                  },)
            ],
          ),
      ),
    );
  }
}
