import 'package:skilllsprints/model/skillModel.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
class SkillDatabase{
  static final SkillDatabase instance = SkillDatabase.init();
  static Database? _database;
  SkillDatabase.init();

  Future<Database> _initialiseDB(String filePath) async{
    final dbPath = await getDatabasesPath();
    final path = join(dbPath , filePath);
    return await openDatabase(path , version: 1 , onCreate: _createDB);
  }
  Future<Database?> get database async{
    if(_database != null) return _database;
    _database = await _initialiseDB("skills.db");
    return _database;
  }
  Future _createDB(Database db  , int version) async{
    final idType = "INTEGER PRIMARY KEY AUTOINCREMENT";
    final intType = "INTEGER NOT NULL";
    final textType = "TEXT NOT NULL";
    await db.execute('''
    CREATE TABLE ${SkillModel.tableName1}(
    ${SkillModel.id} $idType, 
    ${SkillModel.title} $textType,
${SkillModel.targetHours}  $intType , 
    ${SkillModel.completedHours} $intType , 
    ${SkillModel.createdAt} $textType
    
   )
    
    ''');
  }

  Future<Skill> insertSkill(Skill skill) async{
    final db = await instance.database;
    final id = await db!.insert(SkillModel.tableName1, skill.toJson());
    return skill.copyWith(id : id);
  }

  Future<List<Skill>> readSkill() async{
    final db = await instance.database;
    final result = await db!.query(SkillModel.tableName1);
    return result.map((json) => Skill.fromJson(json)).toList();
  }

  Future<int> editSkill(Skill skill) async{
    final db = await instance.database;
    return  await db!.update(SkillModel.tableName1, skill.toJson() , where: "${SkillModel.id} = ?" , whereArgs: [skill.id]);
     }


     Future<int> deleteSkill(Skill skill) async{
    final db = await instance.database;
    return await db!.delete(SkillModel.tableName1 , where: "${SkillModel.id} = ?" , whereArgs: [skill.id]);
     }

     Future<int> updateProgress(Skill skill , int newHours) async{
    final db = await instance.database;
    final result = await db!.query(
      SkillModel.tableName1,
      columns: [SkillModel.completedHours],
      where: "${SkillModel.id} = ?",
      whereArgs: [skill.id],
    );
    int oldHours = 0;
   if(result.isNotEmpty){
     oldHours = result.first[SkillModel.completedHours] as int;
   }
   final totalHours = oldHours + newHours;
   return await db.update(SkillModel.tableName1 , {SkillModel.completedHours : totalHours} , where: "${SkillModel.id} = ?" ,whereArgs: [skill.id]);
  }


  Future<void> deleteAllData() async{
    final db = await instance.database;
    await db!.delete(SkillModel.tableName1);
  }

}

