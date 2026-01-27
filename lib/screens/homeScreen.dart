import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:skilllsprints/controller/progressConroller.dart';
import 'package:skilllsprints/widgets/homeWidgets/listofSkill.dart';
import 'package:skilllsprints/widgets/homeWidgets/searchBar.dart';
import 'package:get/get.dart';
class Homescreen extends StatefulWidget {
  Homescreen({super.key});

  final progressController _progressController = Get.put(progressController());

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: (){} , shape: CircleBorder(), child: Icon(CupertinoIcons.plus ),),
      appBar: AppBar(
        elevation: 3,
        backgroundColor: Colors.white,
        title: Text(
          "SkillSprint",
          style: TextStyle(color: Colors.black, fontSize: 24, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Icon(Icons.settings_outlined, size: 24, color: Colors.black),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Searchbar(searchController: controller),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Obx(() => Listofskill(
                iconData: Icons.edit,
                title: "Learn Spanish",
                number: 12,
                percent: widget._progressController.progress,
              )),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Obx(() => Listofskill(
                iconData: Icons.edit,
                title: "Practice guitar",
                number: 12,
                percent: widget._progressController.progress,
              )),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Obx(() => Listofskill(
                iconData: Icons.edit,
                title: "Read a book",
                number: 12,
                percent: widget._progressController.progress,
              )),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Obx(() => Listofskill(
                iconData: Icons.edit,
                title: "Morning yoga",
                number: 12,
                percent: widget._progressController.progress,
              )),
            ),
          ],
        ),
      ),
    );
  }
}
