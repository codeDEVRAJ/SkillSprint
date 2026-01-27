import 'package:flutter/material.dart';
import 'package:skilllsprints/widgets/addskillWidgets/textfieldSkills.dart';
import 'package:skilllsprints/widgets/editskillWidget/buttons.dart';
class Editskillscreen extends StatelessWidget {
  const Editskillscreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController skillController = TextEditingController();
    TextEditingController targetController = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        elevation: 4,
        centerTitle: true,
        title: Text("Edit Skill" , style: TextStyle(
          color: Colors.black ,
          fontSize: 24 ,
          fontWeight: FontWeight.bold
        ),),
      ),

      body: Padding(padding: EdgeInsets.all(15) ,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Skill Name" , style: TextStyle(color: Colors.black , fontSize: 20 , fontWeight: FontWeight.w500),) ,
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
                color: Colors.black ,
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
