// //UPDATED: CODE BEFORE API INTEGRATION:

// import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';
// import 'package:path_provider/path_provider.dart';
// import 'dart:developer';

// class DatabaseHelper {
//   // Singleton instance
//   static final DatabaseHelper _instance = DatabaseHelper._internal();
//   factory DatabaseHelper() => _instance;
//   static DatabaseHelper get instance => _instance;
//   static Database? _database;

//   // Table names
//   static const String tableOrganization = 'organization';
//   static const String tableBadapatra = 'services';

//   // Common columns
//   static const String columnId = 'id';

//   // Organization table columns
//   static const String columnOrgName = 'name';
//   static const String columnLogo = 'logo';
//   static const String columnPhone = 'phone';
//   static const String columnEmail = 'email';
//   static const String columnWebsite = 'website';

//   // Services table columns
//   static const String columnServiceEn = 'service_en';
//   static const String columnServiceNe = 'service_ne';
//   static const String columnDescEn = 'description_en';
//   static const String columnDescNe = 'description_ne';
//   static const String columnFee = 'fee';
//   static const String columnTimeDays = 'time_days';
//   static const String columnDeptEn = 'department_en';
//   static const String columnDeptNe = 'department_ne';
//   static const String columnFeedback = 'feedback';

//   DatabaseHelper._internal();

//   Future<Database> get database async {
//     if (_database != null) return _database!;
//     _database = await _initDatabase();
//     return _database!;
//   }

//   Future<Database> _initDatabase() async {
//     try {
//       final dir = await getApplicationDocumentsDirectory();
//       final path = join(dir.path, 'badapatra_database.db');
//       log('Database path: $path');

//       return await openDatabase(
//         path,
//         version: 2,
//         onCreate: _onCreate,
//         onUpgrade: _onUpgrade,
//       );
//     } catch (e) {
//       log('Database initialization failed: $e');
//       rethrow;
//     }
//   }

//   Future<void> _onCreate(Database db, int version) async {
//     await db.execute('''
//       CREATE TABLE $tableOrganization (
//         $columnId INTEGER PRIMARY KEY AUTOINCREMENT,
//         $columnOrgName TEXT NOT NULL,
//         $columnLogo TEXT,
//         $columnPhone TEXT,
//         $columnEmail TEXT,
//         $columnWebsite TEXT
//       )
//     ''');

//     await db.execute('''
//       CREATE TABLE $tableBadapatra (
//         $columnId INTEGER PRIMARY KEY AUTOINCREMENT,
//         $columnServiceEn TEXT NOT NULL,
//         $columnServiceNe TEXT NOT NULL,
//         $columnDescEn TEXT,
//         $columnDescNe TEXT,
//         $columnFee REAL NOT NULL,
//         $columnTimeDays INTEGER NOT NULL,
//         $columnDeptEn TEXT NOT NULL,
//         $columnDeptNe TEXT NOT NULL,
//         $columnFeedback TEXT
//       )
//     ''');

//     await _initializeDefaultData(db);
//   }

//   Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
//     if (oldVersion < 2) {
//       await db.execute('''
//         ALTER TABLE $tableBadapatra
//         ADD COLUMN $columnFeedback TEXT
//       ''');
//     }
//   }

//   Future<void> _initializeDefaultData(Database db) async {
//     // Insert default organization info
//     await db.insert(tableOrganization, {
//       columnOrgName: 'भानु नगरपालिका',
//       columnLogo: 'assets/logonepal.jpg',
//       columnPhone: '०६५-४२६६३०',
//       columnEmail: 'bhanu@gmail.com',
//       columnWebsite: 'bhanu.gov.np',
//     });

//     // Insert sample services
//     final sampleServices = [
//       {
//         columnServiceEn: 'Birth Certificate',
//         columnServiceNe: 'जन्म दर्ता',
//         columnDescEn: 'Application for new birth certificate',
//         columnDescNe: 'नयाँ जन्म दर्ताको लागि आवेदन',
//         columnFee: 500.0,
//         columnTimeDays: 7,
//         columnDeptEn: 'Civil Registration',
//         columnDeptNe: 'नागरिक दर्ता',
//         columnFeedback: 'Standard processing',
//       },
//       {
//         columnServiceEn: 'Marriage Certificate',
//         columnServiceNe: 'विवाह दर्ता',
//         columnDescEn: 'Application for marriage registration',
//         columnDescNe: 'विवाह दर्ताको लागि आवेदन',
//         columnFee: 1000.0,
//         columnTimeDays: 14,
//         columnDeptEn: 'Civil Registration',
//         columnDeptNe: 'नागरिक दर्ता',
//         columnFeedback: 'Requires witness',
//       },
//       {
//         columnServiceEn: 'Death Certificate',
//         columnServiceNe: 'मृत्यु दर्ता',
//         columnDescEn: 'Application for death registration',
//         columnDescNe: 'मृत्यु दर्ताको लागि आवेदन',
//         columnFee: 300.0,
//         columnTimeDays: 5,
//         columnDeptEn: 'Civil Registration',
//         columnDeptNe: 'नागरिक दर्ता',
//         columnFeedback: 'Requires medical certificate',
//       },
//     ];

//     for (final service in sampleServices) {
//       await db.insert(tableBadapatra, service);
//     }
//   }

//   // ========== SERVICE OPERATIONS ==========
//   Future<List<Map<String, dynamic>>> getAllServices() async {
//     final db = await database;
//     return await db.query(tableBadapatra);
//   }

//   Future<Map<String, dynamic>?> getServiceById(int id) async {
//     final db = await database;
//     final results = await db.query(
//       tableBadapatra,
//       where: '$columnId = ?',
//       whereArgs: [id],
//       limit: 1,
//     );
//     return results.isNotEmpty ? results.first : null;
//   }

//   Future<int> insertService(Map<String, dynamic> service) async {
//     final db = await database;
//     return await db.insert(tableBadapatra, service);
//   }

//   Future<int> updateService(int id, Map<String, dynamic> service) async {
//     final db = await database;
//     return await db.update(
//       tableBadapatra,
//       service,
//       where: '$columnId = ?',
//       whereArgs: [id],
//     );
//   }

//   Future<int> deleteService(int id) async {
//     final db = await database;
//     return await db.delete(
//       tableBadapatra,
//       where: '$columnId = ?',
//       whereArgs: [id],
//     );
//   }

//   // ========== ORGANIZATION OPERATIONS ==========
//   Future<Map<String, dynamic>?> getOrganizationInfo() async {
//     final db = await database;
//     final results = await db.query(tableOrganization, limit: 1);
//     return results.isNotEmpty ? results.first : null;
//   }

//   Future<int> updateOrganizationInfo(Map<String, dynamic> orgInfo) async {
//     final db = await database;
//     return await db.update(
//       tableOrganization,
//       orgInfo,
//       where: '$columnId = ?',
//       whereArgs: [1], // Assuming single organization record
//     );
//   }

//   // ========== UTILITIES ==========
//   Future<void> clearDatabase() async {
//     final db = await database;
//     await db.delete(tableOrganization);
//     await db.delete(tableBadapatra);
//   }

//   Future<void> close() async {
//     final db = await database;
//     await db.close();
//     _database = null;
//   }

//   Future<void> printDatabaseStats() async {
//     final db = await database;

//     final orgCount =
//         Sqflite.firstIntValue(
//           await db.rawQuery('SELECT COUNT(*) FROM $tableOrganization'),
//         ) ??
//         0;

//     final serviceCount =
//         Sqflite.firstIntValue(
//           await db.rawQuery('SELECT COUNT(*) FROM $tableBadapatra'),
//         ) ??
//         0;

//     log('Database Stats:');
//     log('Organization Records: $orgCount');
//     log('Service Records: $serviceCount');
//   }
// }

import 'dart:convert';
import 'dart:developer';
import 'package:flutter/services.dart' show rootBundle;
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  // Singleton instance
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  static DatabaseHelper get instance => _instance;
  static Database? _database;

  // Table names
  static const String tableOrganization = 'organization';
  static const String tableBadapatra = 'services';
  static const String tableNotice = 'notice';

  // Common columns
  static const String columnId = 'id';

  // Organization table columns
  static const String columnOrgName = 'name';
  static const String columnLogo = 'logo';
  static const String columnPhone = 'phone';
  static const String columnEmail = 'email';
  static const String columnWebsite = 'website';

  // Services table columns
  static const String columnServiceEn = 'service_en';
  static const String columnServiceNe = 'service_ne';
  static const String columnDescEn = 'description_en';
  static const String columnDescNe = 'description_ne';
  static const String columnFee = 'fee';
  static const String columnTimeDays = 'time_days';
  static const String columnDeptEn = 'department_en';
  static const String columnDeptNe = 'department_ne';
  static const String columnFeedback = 'feedback';

  // Notice table columns
  static const String columnNoticeId = 'id';
  static const String columnNotices = 'notices';
  static const String columnSlug = 'slug';
  static const String columnDescription = 'description';
  static const String columnFile = 'file';
  static const String columnOrgId = 'orgid';

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final path = join(dir.path, 'badapatra_database.db');
      log('Database path: $path');

      return await openDatabase(
        path,
        version: 3,
        onCreate: _onCreate,
        onUpgrade: _onUpgrade,
      );
    } catch (e) {
      log('Database initialization failed: $e');
      rethrow;
    }
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tableOrganization (
        $columnId INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnOrgName TEXT NOT NULL,
        $columnLogo TEXT,
        $columnPhone TEXT,
        $columnEmail TEXT,
        $columnWebsite TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE $tableBadapatra (
        $columnId INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnServiceEn TEXT NOT NULL,
        $columnServiceNe TEXT NOT NULL,
        $columnDescEn TEXT,
        $columnDescNe TEXT,
        $columnFee REAL NOT NULL,
        $columnTimeDays INTEGER NOT NULL,
        $columnDeptEn TEXT NOT NULL,
        $columnDeptNe TEXT NOT NULL,
        $columnFeedback TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE $tableNotice (
        $columnNoticeId INTEGER PRIMARY KEY AUTOINCREMENT,
        $columnNotices TEXT,
        $columnSlug TEXT,
        $columnDescription TEXT,
        $columnFile TEXT,
        $columnOrgId INTEGER
      )
    ''');

    await _initializeDefaultData(db);

    // Load JSON data into DB after tables & default data are created
    await _loadBadapatraFromAssetsAfterCreate(db);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('''
        ALTER TABLE $tableBadapatra
        ADD COLUMN $columnFeedback TEXT
      ''');
    }
    if (oldVersion < 3) {
      await db.execute('''
        CREATE TABLE $tableNotice (
          $columnNoticeId INTEGER PRIMARY KEY AUTOINCREMENT,
          $columnNotices TEXT,
          $columnSlug TEXT,
          $columnDescription TEXT,
          $columnFile TEXT,
          $columnOrgId INTEGER
        )
      ''');
    }
  }

  Future<void> _initializeDefaultData(Database db) async {
    await db.insert(tableOrganization, {
      columnOrgName: 'भानु नगरपालिका',
      columnLogo: 'assets/logonepal.jpg',
      columnPhone: '०६५-४२६६३०',
      columnEmail: 'bhanu@gmail.com',
      columnWebsite: 'bhanu.gov.np',
    });

    final sampleServices = [
      {
        columnServiceEn: 'Birth Certificate',
        columnServiceNe: 'जन्म दर्ता',
        columnDescEn: 'Application for new birth certificate',
        columnDescNe: 'नयाँ जन्म दर्ताको लागि आवेदन',
        columnFee: 500.0,
        columnTimeDays: 7,
        columnDeptEn: 'Civil Registration',
        columnDeptNe: 'नागरिक दर्ता',
        columnFeedback: 'Standard processing',
      },
      {
        columnServiceEn: 'Marriage Certificate',
        columnServiceNe: 'विवाह दर्ता',
        columnDescEn: 'Application for marriage registration',
        columnDescNe: 'विवाह दर्ताको लागि आवेदन',
        columnFee: 1000.0,
        columnTimeDays: 14,
        columnDeptEn: 'Civil Registration',
        columnDeptNe: 'नागरिक दर्ता',
        columnFeedback: 'Requires witness',
      },
      {
        columnServiceEn: 'Death Certificate',
        columnServiceNe: 'मृत्यु दर्ता',
        columnDescEn: 'Application for death registration',
        columnDescNe: 'मृत्यु दर्ताको लागि आवेदन',
        columnFee: 300.0,
        columnTimeDays: 5,
        columnDeptEn: 'Civil Registration',
        columnDeptNe: 'नागरिक दर्ता',
        columnFeedback: 'Requires medical certificate',
      },
    ];

    for (final service in sampleServices) {
      await db.insert(tableBadapatra, service);
    }
  }

  // ========== Load JSON after DB create ==========
  Future<void> _loadBadapatraFromAssetsAfterCreate(Database db) async {
    final String jsonString = await rootBundle.loadString(
      'assets/data/badapatra.json',
    );
    final Map<String, dynamic> jsonData = jsonDecode(jsonString);
    final List<dynamic> services = jsonData['badapatradata'];

    final batch = db.batch();

    for (final s in services) {
      batch.insert(tableBadapatra, {
        columnServiceEn: '',
        columnServiceNe: s['service_typename'] ?? '',
        columnDescEn: '',
        columnDescNe: s['service_recdetail'] ?? '',
        columnFee: _parseFee(s['fee']),
        columnTimeDays: _parseTimeDays(s['time']),
        columnDeptEn: s['service_provider'] ?? '',
        columnDeptNe: s['complain_listen'] ?? '',
        columnFeedback: '',
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    }

    await batch.commit(noResult: true);
    log('📥 Loaded Badapatra from local JSON file after DB creation.');
  }

  // ========== Public method to load JSON anytime manually ==========
  Future<void> loadBadapatraFromAssets() async {
    final db = await database;
    final String jsonString = await rootBundle.loadString(
      'assets/data/badapatra.json',
    );
    final Map<String, dynamic> jsonData = jsonDecode(jsonString);
    final List<dynamic> services = jsonData['badapatradata'];

    final batch = db.batch();

    for (final s in services) {
      batch.insert(tableBadapatra, {
        columnServiceEn: '',
        columnServiceNe: s['service_typename'] ?? '',
        columnDescEn: '',
        columnDescNe: s['service_recdetail'] ?? '',
        columnFee: _parseFee(s['fee']),
        columnTimeDays: _parseTimeDays(s['time']),
        columnDeptEn: s['service_provider'] ?? '',
        columnDeptNe: s['complain_listen'] ?? '',
        columnFeedback: '',
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    }

    await batch.commit(noResult: true);
    log('📥 Loaded Badapatra from local JSON file.');
  }

  // ========== Helper parsing methods ==========
  double _parseFee(dynamic fee) {
    if (fee == null) return 0.0;
    if (fee is double) return fee;
    if (fee is int) return fee.toDouble();
    if (fee is String) return double.tryParse(fee) ?? 0.0;
    return 0.0;
  }

  int _parseTimeDays(dynamic time) {
    if (time == null) return 0;
    if (time is int) return time;
    if (time is String) return int.tryParse(time) ?? 0;
    if (time is double) return time.toInt();
    return 0;
  }

  // ========== Other CRUD and utility methods go here (unchanged) ==========
  // ... (your existing code for getAllServices, insert, update, delete, etc.) ...

  Future<List<Map<String, dynamic>>> getAllServices() async {
    final db = await database;
    final result = await db.query(tableBadapatra);
    return result;
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
    _database = null;
  }

  Future<void> printDatabaseStats() async {
    final db = await database;

    final orgCount =
        Sqflite.firstIntValue(
          await db.rawQuery('SELECT COUNT(*) FROM $tableOrganization'),
        ) ??
        0;

    final serviceCount =
        Sqflite.firstIntValue(
          await db.rawQuery('SELECT COUNT(*) FROM $tableBadapatra'),
        ) ??
        0;

    final noticeCount =
        Sqflite.firstIntValue(
          await db.rawQuery('SELECT COUNT(*) FROM $tableNotice'),
        ) ??
        0;

    log('Database Stats:');
    log('Organization Records: $orgCount');
    log('Service Records: $serviceCount');
    log('Notice Records: $noticeCount');
  }
}
