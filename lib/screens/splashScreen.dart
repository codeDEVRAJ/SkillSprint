import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skilllsprints/controller/splashController.dart';
import 'package:skilllsprints/routes/routesName.dart';
class Splashscreen extends StatelessWidget {
  Splashscreen({super.key});
  final SplashController _splashController = Get.put(SplashController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
         Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF5A60D1),
                  Color(0xFF3F449E),
                ],
              ),
          ),

        ),
          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.center,
                radius: 1.2,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.25),
                ],
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                  center: Alignment.center,
                  radius: 0.8,
                  colors: [
                Colors.white.withOpacity(0.12),
                Colors.transparent,
              ])
            ),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0, -0.2),
                radius: 0.4,
                colors: [
                  Colors.white.withOpacity(0.08),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                
                Image(image: AssetImage("image/img.png") ),
                
                Text("SkillSprint" , style: TextStyle( color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.3,), )
              ],
            ),
          )
    ]
      ),
    );
  }
}
