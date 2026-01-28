import 'package:flutter/material.dart';
import 'package:skilllsprints/controller/progressConroller.dart';
import 'package:skilllsprints/widgets/addskillWidgets/textfieldSkills.dart';
import 'package:skilllsprints/widgets/deletebuttonWidget/deleteButton.dart';
import 'package:skilllsprints/widgets/editskillWidget/buttons.dart';
import 'package:get/get.dart';
class Editskillscreen extends StatelessWidget {
   Editskillscreen({super.key});

  final progressController _progressController = Get.put(progressController());
  @override
  Widget build(BuildContext context) {
    TextEditingController skillController = TextEditingController();
    TextEditingController targetController = TextEditingController();
    return Scaffold(
      backgroundColor: _progressController.drk.value ? Colors.black : Colors.white,
      appBar: AppBar(
        elevation: 4,
        centerTitle: true,
        title: Text("Edit Skill" , style: TextStyle(
            color: _progressController.drk.value ? Colors.white : Colors.black,
            fontSize: 24 ,
          fontWeight: FontWeight.bold
        ),),
        actions: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: IconButton(onPressed: (){

              Get.defaultDialog(
                backgroundColor: Colors.white,
                title: "Delete Skill" ,
                titlePadding: EdgeInsets.all(15) ,
                content: Text("Are you sure you want to delete 'Daily Meditation' ? \n"
                    "This action cannot be undone" , style: TextStyle(color: Colors.black54 , fontSize: 18 , fontWeight: FontWeight.w400),) ,
                contentPadding: EdgeInsets.all(15),
                cancel: Deletebutton(title: "Cancel", color: Colors.white, textColor: Colors.black54, onPressed: () { Get.back();} ,) ,
                confirm: Deletebutton(title: "Delete", color: Colors.redAccent.shade200, textColor: Colors.white, onPressed: () {  },) ,
                );

            },
                icon: Icon(Icons.delete_outline  , size: 24, color: _progressController.drk.value ? Colors.white  : Colors.black,)),
          )
        ],
      ),

      body: Padding(padding: EdgeInsets.all(15) ,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Skill Name" , style: TextStyle( color: _progressController.drk.value ? Colors.white : Colors.black, fontSize: 20 , fontWeight: FontWeight.w500),) ,
              SizedBox(height: 10,) ,
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Textfieldskills(controller: skillController, title: "Edit your Skills"),
              ) ,
            ],
          ),
          SizedBox(height: 20,) ,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Target"  , style: TextStyle(
                  color: _progressController.drk.value ? Colors.white : Colors.black,
                fontWeight: FontWeight.w500 ,
                fontSize: 20
              ),),
              SizedBox(height: 10,) ,
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Textfieldskills(controller: targetController, title: "365"),
              )
            ],
          ) ,

          SizedBox(height: 30,) ,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Buttons(title: "Update", color: Colors.deepPurpleAccent, textColor: Colors.white) ,
              SizedBox(width: 8,) ,
              Buttons(title: "Cancel", color: Colors.white, textColor: Colors.black)
            ],
          )

        ],
      ),
      ),

    );
  }
}
