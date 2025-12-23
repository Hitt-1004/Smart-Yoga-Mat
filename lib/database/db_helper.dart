import 'package:smart_yoga_mat_app/models/prod.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static const _databaseName = 'yoga_mat.db';
  static const _databaseVersion = 1;
  static const audioTable = 'audio_files';
  static const productTable = 'products';
  static const analyticsTable = 'analytics';
  
  static const columnId = 'id';
  static const columnTitle = 'title';
  static const columnUrl = 'url';
  static const columnDescription = 'description';
  static const columnImageUrl = 'image_url';
  static const columnSessionCount = 'session_count';
  static const columnFunctionUsed = 'function_used';
  
  DatabaseHelper._privateConstructor();
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

  static Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = join(await getDatabasesPath(), _databaseName);
    return await openDatabase(path, version: _databaseVersion, onCreate: _onCreate);
  }

  void _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $audioTable (
        $columnId INTEGER PRIMARY KEY,
        $columnTitle TEXT NOT NULL,
        $columnUrl TEXT NOT NULL
      );
      CREATE TABLE $productTable (
        $columnId INTEGER PRIMARY KEY,
        $columnTitle TEXT NOT NULL,
        $columnDescription TEXT,
        $columnImageUrl TEXT
      );
      CREATE TABLE $analyticsTable (
        $columnId INTEGER PRIMARY KEY,
        $columnSessionCount INTEGER DEFAULT 0,
        $columnFunctionUsed TEXT
      );
    ''');
  }

  // Insert audio data
  Future<int> insertAudio(Map<String, dynamic> row) async {
    Database db = await database;
    return await db.insert(audioTable, row);
  }

  // Query all audio files
  Future<List<Map<String, dynamic>>> queryAllAudio() async {
    Database db = await database;
    return await db.query(audioTable);
  }

  // Insert product data
  Future<void> insertProduct(Product product) async {
    final db = await database;
    await db.insert(
      'products',
      product.toMap(), // Convert the Product object to Map<String, dynamic>
      conflictAlgorithm: ConflictAlgorithm.replace, // This will replace existing records with the same ID
    );
  }

  // Query all products
  Future<List<Map<String, dynamic>>> queryAllProducts() async {
    Database db = await database;
    return await db.query(productTable);
  }

  // Update analytics data
  Future<int> updateAnalytics(Map<String, dynamic> row) async {
    Database db = await database;
    return await db.update(analyticsTable, row, where: '$columnId = ?', whereArgs: [1]);
  }

  // Query analytics data
  Future<Map<String, dynamic>?> queryAnalytics() async {
    Database db = await database;
    var result = await db.query(analyticsTable, limit: 1);
    if (result.isNotEmpty) {
      return result.first;
    }
    return null;
  }
}
