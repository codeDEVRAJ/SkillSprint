import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:skilllsprints/controller/SkillController.dart';
import 'package:skilllsprints/routes/routesName.dart';

class Listofskill extends StatelessWidget {
  final String title;
  final int number;
  final double percent;
  final Color color;
  final int target;
  final VoidCallback onPressed;
  final VoidCallback onPressed2;
  final double val;
  Listofskill({
    super.key,
    required this.title,
    required this.number,
    required this.percent,
    required this.color ,
    required this.target ,
    required this.onPressed ,
    required this.onPressed2 ,
    required this.val
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: Card(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                          color: color,
                          fontWeight: FontWeight.bold,
                          fontSize: 23),
                    ),
                    Spacer(),
                  IconButton(onPressed: onPressed2, icon: Icon(Icons.edit, size: 30, color: color,) )
                  ],
                ),
                SizedBox(height: 10),
                Text(
                  "$number / $target hours",
                  style: TextStyle(
                      color: color,
                      fontSize: 20,
                      fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 30),
                Row(
                  children: [
                    Expanded(
                      child: LinearProgressIndicator(
                        value:val.toDouble(),
                        minHeight: 8,
                        valueColor: AlwaysStoppedAnimation(Colors.blue),
                      ),
                    ),
                    SizedBox(width: 6),
                    ElevatedButton(
                      onPressed: onPressed,
                      child: Icon(
                        Icons.edit_attributes,
                        size: 30,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
