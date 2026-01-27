import 'package:get/get.dart';
import 'package:skilllsprints/routes/routesName.dart';

class SplashController extends GetxController{
  void delayin(){
    Future.delayed(Duration(seconds: 2) , () => Get.offNamed(RouteName.getHomePage()));
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    delayin();
  }
}