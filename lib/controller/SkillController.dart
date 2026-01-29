import 'package:get/get.dart';
import 'package:skilllsprints/Database/database.dart';
import 'package:skilllsprints/model/skillModel.dart';
class SkillController extends GetxController{
  final RxList<Skill> skills = <Skill>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchSkills();
  }

  Future<void> fetchSkills() async{
    isLoading.value = true;
    final data = await SkillDatabase.instance.readSkill();
    skills.assignAll(data);
    isLoading.value  = false;
  }
}