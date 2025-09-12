import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/projeto.dart';

class ProjetoDatabase {
  static final ProjetoDatabase instance = ProjetoDatabase._init();
  static Database? _database;

  ProjetoDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('projetos.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE projetos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nome TEXT NOT NULL,
        descricao TEXT NOT NULL,
        status TEXT NOT NULL
      )
    ''');
  }

  Future<Projeto> create(Projeto projeto) async {
    final db = await instance.database;
    final id = await db.insert('projetos', projeto.toMap());
    return projeto..id = id;
  }

  Future<List<Projeto>> readAll({String? status}) async {
    final db = await instance.database;
    final where = status != null ? 'status = ?' : null;
    final whereArgs = status != null ? [status] : null;
    final result = await db.query(
      'projetos',
      where: where,
      whereArgs: whereArgs,
    );
    return result.map((map) => Projeto.fromMap(map)).toList();
  }

  Future<int> update(Projeto projeto) async {
    final db = await instance.database;
    return db.update(
      'projetos',
      projeto.toMap(),
      where: 'id = ?',
      whereArgs: [projeto.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await instance.database;
    return db.delete('projetos', where: 'id = ?', whereArgs: [id]);
  }

  Future close() async {
    final db = _database;
    if (db != null) {
      await db.close();
    }
  }
}
