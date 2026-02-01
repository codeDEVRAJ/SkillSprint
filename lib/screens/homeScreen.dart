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

class _HomescreenState extends State<Homescreen> {
  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Obx(() =>  Scaffold(
      backgroundColor: widget._progressController.drk.value
          ? Colors.black : Colors.white,

      floatingActionButton: FloatingActionButton(onPressed: (){
        Get.toNamed(RouteName.getAddSkillPage()
        );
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

      body:  SafeArea(
        
        child: SingleChildScrollView(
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
                  child: Obx(()  {
                    if(_skillController.skills.isEmpty ){
                     return emptySkillUI(context);
                    }
                    return SizedBox(
                      child: ListView.builder(
          
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: _skillController.skills.length,
                        itemBuilder: (context , index)  {
                          final skill = _skillController.skills[index];
                          final val = _skillController.percentage(skill.completedHours, skill.targetHours);

                          return  Listofskill(title: skill.title,
                                val: val /100,
                                number: skill.completedHours,
                                percent: widget._progressController.progress,
                                onPressed2: (){
                            Get.toNamed(RouteName.getEditSkillPage() ,arguments: skill);

                            },
                                onPressed: (){
                                  Get.toNamed(RouteName.getDetailViewPage(),
                                  arguments: skill
                                  );
                                },
                                target:  skill.targetHours,
                                color: widget._progressController.drk.value ? Colors.white : Colors.black,
                            );
          
                                    }),
                    ); }
                  ),
          
                ),
          
              ],
            ),
        ),
      ),

    )
    );
  }
  Widget emptySkillUI(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),

      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12) ,
            color: Colors.white ,
            boxShadow: [BoxShadow(
                color: Colors.black12 ,
                blurRadius: 2
            )]
        ),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              Image(image: AssetImage("image/img1.png")) ,
              SizedBox(height: 20,) ,
              Text("No skill added yet" , style: TextStyle(color: Colors.black , fontSize: 30, fontWeight: FontWeight.bold),) ,
              SizedBox(height: 20,) ,
              Text("Get started by adding your first skill\n add begin tracking your progress!" , style: TextStyle(color: Colors.black45 , fontWeight: FontWeight.w400 , fontSize: 22),) ,
              SizedBox(height: 20,) ,

              SizedBox(
                height: MediaQuery.of(context).size.width/6,
                width: MediaQuery.of(context).size.width/2,

                child: ElevatedButton(onPressed: (){
                  Get.toNamed(RouteName.getAddSkillPage()
                  );
                },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12) ,
                      ) ,
                      backgroundColor: Colors.deepPurple
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Text("Add Skill" , style: TextStyle(color: Colors.white , fontWeight: FontWeight.w600 , fontSize: 20),),
                    )),
              ) ,

            ],
          ),
        ),
      ),
    );
  }
}
