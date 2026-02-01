import 'package:get/get.dart';
import 'package:skilllsprints/Database/database.dart';
import 'package:skilllsprints/model/skillModel.dart';
class SkillController extends GetxController{
  late RxList<Skill> skills = <Skill>[].obs;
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

  Future<void> insertSkills(
      String title,
      int targetHours,
      int completedHours,
      String createdAt,
      ) async {
    final skill = await SkillDatabase.instance.insertSkill(
      Skill(
        title: title,
        targetHours: targetHours,
        completedHours: completedHours,
        createdAt: createdAt,
      ),
    );

    skills.add(skill); // ✅ correct
  }

Future<void> editSKill(Skill updateSkill) async{
    await SkillDatabase.instance.editSkill(updateSkill);
    final index = await skills.indexWhere((s) => s.id == updateSkill.id);
    if(index != -1){
      skills[index] = updateSkill;
    }
}

Future<int> deleteSkill(Skill deleteSkill) async{

 skills.removeWhere((s) => s.id == deleteSkill.id);
 return await SkillDatabase.instance.deleteSkill(deleteSkill);
}

Future<void> addProgress(Skill adDProgress , int newHours) async{
     await SkillDatabase.instance.updateProgress(adDProgress, newHours);
    await fetchSkills();
}

double percentage( int comple , int trgt) {
  print("comple: ${comple}, trgt: ${trgt}");
  if (trgt == 0) return 0;
   final per = (comple.toDouble() / trgt.toDouble()) * 100;
   print(per);
   return per;

}

Future<void> getDeleteALlData() async{
    await SkillDatabase.instance.deleteAllData();
    fetchSkills();
}



}