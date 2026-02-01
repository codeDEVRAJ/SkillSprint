import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:skilllsprints/controller/progressConroller.dart';
class Tilesetting extends StatelessWidget {
  final String title;
  IconData icon;
  final Color color;
  VoidCallback? onPressed;
  final progressController _progressController = Get.put(progressController() );
   Tilesetting({super.key , required this.title , this.icon = Icons.data_usage , required this.color , this.onPressed  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: InkWell(
        onTap: onPressed,
        child: ListTile(
          leading: Icon(icon , size: 28 ,color: _progressController.drk.value ?Colors.white : Colors.black ,),
          title: Text(title , style: TextStyle(color: color , fontSize: 20 , fontWeight: FontWeight.w500),),

        ),
      ),
    );
  }
}
