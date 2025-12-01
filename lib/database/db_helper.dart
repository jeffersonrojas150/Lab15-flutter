import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/curso.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'cursos_database.db');
    
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE cursos(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT,
        profesor TEXT,
        descripcion TEXT,
        duracion TEXT,
        nivel TEXT
      )
    ''');
  }


  Future<int> insertCurso(Curso curso) async {
    Database db = await database;
    return await db.insert('cursos', curso.toMap());
  }

  Future<List<Curso>> getCursos() async {
    Database db = await database;
    final List<Map<String, dynamic>> maps = await db.query('cursos');
    
    return List.generate(maps.length, (i) {
      return Curso.fromMap(maps[i]);
    });
  }

  Future<int> updateCurso(Curso curso) async {
    Database db = await database;
    return await db.update(
      'cursos',
      curso.toMap(),
      where: 'id = ?',
      whereArgs: [curso.id],
    );
  }

  Future<int> deleteCurso(int id) async {
    Database db = await database;
    return await db.delete(
      'cursos',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}