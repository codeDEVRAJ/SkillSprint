import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilllsprints/controller/SkillController.dart';
import 'package:skilllsprints/controller/progressConroller.dart';
import 'package:skilllsprints/widgets/deletebuttonWidget/deleteButton.dart';
import 'package:skilllsprints/widgets/settingWidget/tileSetting.dart';
class Settingscreen extends StatelessWidget {
  Settingscreen({super.key});

  final progressController _progrssController  =
  Get.find<progressController>();
  final SkillController _skillController = Get.find<SkillController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 100,
        actions: [
          Padding(
            padding: const EdgeInsets.all(9.0),
            child: Text("Settings" , style: TextStyle(color: _progrssController.drk.value ?Colors.white : Colors.black , fontWeight: FontWeight.bold , fontSize: 24),),
          )
        ],
        elevation: 4,
        leading:SizedBox(
          child: Row(
            children: [
              IconButton(onPressed: (){
                Get.back();
              }, icon: Icon(Icons.arrow_back_ios_new  , color: Colors.deepPurpleAccent, size: 28,)) ,

              Text("Back" , style: TextStyle(color: Colors.deepPurpleAccent , fontSize: 18 , fontWeight: FontWeight.w400))
            ],
          ),
        )
      ),

      body: Column(
        children: [
          GestureDetector(
            onTap: (){
              Get.defaultDialog(
                title: "Delete All Data" ,
                content: Text("Are you sure you want to delete all Data"
                    "this data can never be retrivable again" , style: TextStyle(color: Colors.black , fontSize: 16),) ,
                confirm: Deletebutton(color: Colors.red.shade200, textColor: Colors.white, title: "Delete", onPressed: (){
                  _skillController.getDeleteALlData();
                  Get.back();
                  Get.back();
                  Get.back();
                }) ,
                cancel: Deletebutton(color: Colors.white,
                    textColor: Colors.black,
                    title: "Cancel", onPressed: (){
                  Get.back();
                    })
              );
            },
              child: Tilesetting(title: "Reset All Data" , color: Colors.redAccent)) ,
          Obx(()=> Tilesetting(title: "Dark Mode" , onPressed: (){
            _progrssController.drk.value = !_progrssController.drk.value;
            Get.changeTheme(
              _progrssController.drk.value
                  ? ThemeData.dark()
                  : ThemeData.light(),
            );
          },color: _progrssController.drk.value ?Colors.white : Colors.black , icon: Icons.dark_mode,)) ,
          Obx(()=> Tilesetting(title: "About Skillsprint",color: _progrssController.drk.value ?Colors.white : Colors.black , icon: Icons.apps,))
        ],
      ),

    );
  }
}
