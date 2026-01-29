import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:skilllsprints/controller/progressConroller.dart';
import 'package:skilllsprints/model/skillModel.dart';
import 'package:skilllsprints/routes/routesName.dart';
import 'package:skilllsprints/widgets/homeWidgets/listofSkill.dart';
import 'package:skilllsprints/widgets/homeWidgets/searchBar.dart';
import 'package:get/get.dart';

import '../controller/SkillController.dart';
class Homescreen extends StatefulWidget {
  Homescreen({super.key});

  final progressController _progressController = Get.put(progressController());

  @override
  State<Homescreen> createState() => _HomescreenState();
}
final SkillController _skillController = Get.put(SkillController());
final skill= _skillController.skills[0];



class _HomescreenState extends State<Homescreen> {
  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Obx(() =>  Scaffold(
      backgroundColor: widget._progressController.drk.value
          ? Colors.black : Colors.white,

      floatingActionButton: FloatingActionButton(onPressed: (){
        Get.toNamed(RouteName.getAddSkillPage());
      } , shape: CircleBorder(), child: Icon(CupertinoIcons.plus ),),
      appBar:
         AppBar(
          elevation: 3,
          backgroundColor:widget._progressController.drk.value ? Colors.black : Colors.white,
          title: Text(
            "SkillSprint",
            style: TextStyle(color:widget._progressController.drk.value ? Colors.white :  Colors.black, fontSize: 24, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          actions: [
            Obx(() => IconButton(onPressed: (){
              widget._progressController.drk.value = !widget._progressController.drk.value;
              Get.changeTheme(widget._progressController.drk.value ? ThemeData.dark() : ThemeData.light());
            },
                icon: widget._progressController.drk.value ? Icon(Icons.sunny , color: Colors.orange,)  : Icon(Icons.dark_mode , color: Colors.black,))),
            IconButton(
              icon: Icon(Icons.settings_outlined, color:widget._progressController.drk.value ? Colors.white :  Colors.black),
              onPressed: () {
                Get.toNamed(RouteName.getSettingScreen());
              },
            ),
          ],

        ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Searchbar(searchController: controller , color: widget._progressController.drk.value ? Colors.white : Colors.white),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Obx(()  => Listofskill(

               title: "${justCheck()}",
                color: widget._progressController.drk.value ? Colors.white : Colors.black,
                number: 12,
                percent: widget._progressController.progress,
              ) ),

            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Obx(() => Listofskill(
                title: "Practice guitar",
                color: widget._progressController.drk.value ? Colors.white : Colors.black,
                number: 12,
                percent: widget._progressController.progress,
              )),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Obx(() => Listofskill(
                title: "Read a book",
                color: widget._progressController.drk.value ? Colors.white : Colors.black,
                number: 12,
                percent: widget._progressController.progress,
              )),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Obx(() => Listofskill(
                title: "Morning yoga",
                color: widget._progressController.drk.value ? Colors.white : Colors.black,
                number: 12,
                percent: widget._progressController.progress,
              )),
            ),
          ],
        ),
      ),
    )
    );
  }
}
