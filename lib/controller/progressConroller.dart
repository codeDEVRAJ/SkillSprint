import 'package:get/get.dart';
class progressController extends GetxController{

RxInt current = 80.obs;
RxInt target = 100.obs;

RxBool drk = false.obs;



double get progress => current.value/target.value;

}