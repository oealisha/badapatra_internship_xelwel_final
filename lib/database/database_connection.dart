import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseConnection extends ChangeNotifier {
  Database? _database;

  List<Map<String, dynamic>> _localServices = [];

  List<Map<String, dynamic>> get localServices => _localServices;

  /// Initialize database connection
  Future<void> initialize() async {
    _database = await _initDatabase();
    await loadServices(); // Load data on init
  }

  /// Open or create the database
  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'services.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE services (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            service_en TEXT,
            service_np TEXT
          )
        ''');
      },
    );
  }

  /// Load all services from the database
  Future<void> loadServices() async {
    if (_database == null) return;

    final List<Map<String, dynamic>> maps = await _database!.query('services');
    _localServices = maps;
    notifyListeners();
  }

  /// Insert a new service
  Future<void> insertService(String serviceEn, String serviceNp) async {
    if (_database == null) return;

    await _database!.insert(
      'services',
      {
        'service_en': serviceEn,
        'service_np': serviceNp,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

    await loadServices(); // reload after insert
  }

  /// Clear all services (optional helper)
  Future<void> clearServices() async {
    if (_database == null) return;
    await _database!.delete('services');
    await loadServices();
  }
}
