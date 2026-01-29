class SkillModel{
  static String tableName1 = "skillTable";
  static String id = 'id';
  static String title = "title";
  static String targetHours  ="targetHours";
  static String completedHours = "completedHours";
  static String createdAt = "createdAt";
}
class Skill {
  int? id;
  String title;
  int targetHours;
  int completedHours;
  DateTime createdAt;

  Skill({
    this.id,
    required this.title,
    required this.targetHours,
    required this.completedHours,
    required this.createdAt,
  });

  Skill copyWith({
    int? id ,
    String? title ,
    int? targetHours,
    int? completedHours,
    DateTime? createdAt

}){
    return Skill(
        id: id ?? this.id,
        title: title ?? this.title,
        targetHours: targetHours ?? this.targetHours,
        completedHours: completedHours ?? this.completedHours,
        createdAt: createdAt ??this.createdAt
    );
  }

  static Skill fromJson(Map<String , dynamic> json) {
    return Skill(
        id: json['id'] as int,
        title: json['title'] as String,
        targetHours: json['targetHours'] as int,
        completedHours: json['completedHours'] as int,
        createdAt: DateTime.parse(json['created']));
  }

  Map<String,  dynamic> toJson() {
    return {
      SkillModel.id : id ,
      SkillModel.title : title,
      SkillModel.createdAt : createdAt ,
      SkillModel.targetHours : targetHours ,
      SkillModel.completedHours : completedHours
    };
  }


}
