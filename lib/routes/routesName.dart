import 'package:get/get.dart';
import 'package:skilllsprints/screens/addskillScreen.dart';
import 'package:skilllsprints/screens/detailskillviewScreen.dart';
import 'package:skilllsprints/screens/editskillScreen.dart';
import 'package:skilllsprints/screens/homeScreen.dart';
import 'package:skilllsprints/screens/settingScreen.dart';
import 'package:skilllsprints/screens/splashScreen.dart';


class RouteName{
  static const String initial= "/";
  static const String homePage = "/home-page";
  static const String addSkills = "/add-skills";
  static const String editSkills = "/edit-skills";
  static const String detailScreen = "/detail-screen";
  static const String settingScreen = "/setting-Screen" ;

  static String getInitial() => initial;
  static String getHomePage() => homePage;
  static String getAddSkillPage() => addSkills;
  static String getEditSkillPage()=> editSkills;
  static String getDetailViewPage() => detailScreen;
  static String getSettingScreen() => settingScreen;


  static List<GetPage> routes =[
    GetPage(name: initial,  page:()=> Splashscreen())  ,
    GetPage(name: homePage, page: ()=> Homescreen()),
    GetPage(name: addSkills, page:()=> Addskillscreen()),
    GetPage(name: editSkills, page:()=> Editskillscreen()) ,
    GetPage(name: detailScreen, page:()=> Detailskillviewscreen()),
    GetPage(name: settingScreen, page: ()=> Settingscreen())

  ];

}