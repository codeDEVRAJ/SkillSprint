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
${SkillModel.targetHours}    targetHours $intType , 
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
}