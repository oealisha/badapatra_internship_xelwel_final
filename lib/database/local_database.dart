import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:flutter/foundation.dart'; // For debugPrint

class LocalDatabase {
  static final LocalDatabase _instance = LocalDatabase._internal();
  factory LocalDatabase() => _instance;
  static Database? _database;

  LocalDatabase._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'badapatra.db');

    return await openDatabase(
      path,
      version: 2, // Incremented version for new table
      onCreate: (db, version) async {
        await _createTables(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await _createNoticeTable(db);
        }
      },
    );
  }

  Future<void> _createTables(Database db) async {
    // Create Organization Table
    await db.execute('''
      CREATE TABLE organization_info(
        org_code TEXT PRIMARY KEY,
        orgname TEXT,
        orgname_np TEXT,
        slogan TEXT,
        orgaddress1 TEXT,
        website TEXT,
        contact TEXT,
        email TEXT,
        logo TEXT
      )
    ''');

    // Create User Table
    await db.execute('''
      CREATE TABLE user_info(
        userid INTEGER PRIMARY KEY,
        username TEXT,
        email TEXT,
        orgid TEXT
      )
    ''');

    // Create Services Table
    await db.execute('''
      CREATE TABLE services(
        code TEXT PRIMARY KEY,
        service_typename TEXT,
        service_recdetail TEXT,
        fee TEXT,
        time TEXT,
        service_provider TEXT,
        complain_listen TEXT,
        order_column INTEGER,
        image_url TEXT,
        audio_url TEXT
      )
    ''');

    // Create Team Members Table
    await db.execute('''
      CREATE TABLE teams(
        id TEXT PRIMARY KEY,
        name TEXT,
        designation TEXT,
        attachment TEXT,
        phone TEXT,
        address TEXT
      )
    ''');

    // Create Notice Table
    await _createNoticeTable(db);
  }

  Future<void> _createNoticeTable(Database db) async {
    await db.execute('''
      CREATE TABLE notice(
        id INTEGER PRIMARY KEY,
        notices TEXT,
        slug TEXT,
        description TEXT,
        file TEXT,
        orgid INTEGER
      )
    ''');
  }

  // Method to save multiple services to the database
  static Future<void> saveServices(List<dynamic> services) async {
    final db = await _instance.database;
    final batch = db.batch();

    for (final service in services) {
      batch.insert('services', {
        'code': service['code'].toString(),
        'service_typename': service['service_typename']?.toString() ?? '',
        'service_recdetail': service['service_recdetail']?.toString() ?? '',
        'fee': service['fee']?.toString() ?? '',
        'time': service['time']?.toString() ?? '',
        'service_provider': service['service_provider']?.toString() ?? '',
        'complain_listen': service['complain_listen']?.toString() ?? '',
        'order_column': int.tryParse(service['order']?.toString() ?? '0') ?? 0,
        'image_url': service['image_url']?.toString() ?? '',
        'audio_url': service['audio_url']?.toString() ?? '',
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    }

    await batch.commit();
    debugPrint('✅ Saved ${services.length} services to database');
  }

  // Notice CRUD Operations
  Future<int> insertNotice(Map<String, dynamic> notice) async {
    final db = await database;
    return await db.insert('notice', notice);
  }

  Future<List<Map<String, dynamic>>> getNotices() async {
    final db = await database;
    return await db.query('notice');
  }

  Future<int> updateNotice(Map<String, dynamic> notice) async {
    final db = await database;
    return await db.update(
      'notice',
      notice,
      where: 'id = ?',
      whereArgs: [notice['id']],
    );
  }

  Future<int> deleteNotice(int id) async {
    final db = await database;
    return await db.delete('notice', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> saveNotices(List<dynamic> notices) async {
    final db = await database;
    final batch = db.batch();

    for (final notice in notices) {
      batch.insert('notice', {
        'id': notice['id'],
        'notices': notice['notices']?.toString() ?? '',
        'slug': notice['slug']?.toString() ?? '',
        'description': notice['description']?.toString() ?? '',
        'file': notice['file']?.toString() ?? '',
        'orgid': notice['orgid'] ?? 0,
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    }

    await batch.commit();
    debugPrint('✅ Saved ${notices.length} notices to database');
  }
}
