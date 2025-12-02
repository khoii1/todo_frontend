import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;
  static const String _databaseName = 'todo_app.db';
  static const int _databaseVersion = 1;

  // Helper method to find project root directory (contains pubspec.yaml)
  Future<Directory?> _findProjectRoot() async {
    try {
      // Strategy 1: Check Directory.current first (when running from project root)
      Directory searchDir = Directory.current;
      for (int i = 0; i < 10; i++) {
        final pubspecFile = File(path.join(searchDir.path, 'pubspec.yaml'));
        if (await pubspecFile.exists()) {
          return searchDir;
        }
        
        // Go up one level
        final parent = searchDir.parent;
        if (parent.path == searchDir.path) {
          // Reached root, can't go higher
          break;
        }
        searchDir = parent;
      }
      
      // Strategy 2: Try to find from script location (for development)
      try {
        final scriptPath = Platform.script.toFilePath();
        if (scriptPath.isNotEmpty) {
          searchDir = File(scriptPath).parent;
          // Go up from lib/data/datasources/local/ to project root
          for (int i = 0; i < 5; i++) {
            final pubspecFile = File(path.join(searchDir.path, 'pubspec.yaml'));
            if (await pubspecFile.exists()) {
              return searchDir;
            }
            final parent = searchDir.parent;
            if (parent.path == searchDir.path) break;
            searchDir = parent;
          }
        }
      } catch (e) {
        // Ignore script path errors
      }
      
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    Directory databaseDir;
    
    // Chỉ lưu vào project folder trên desktop (Windows, Linux, macOS)
    // Trên mobile (Android, iOS) thì dùng documents directory
    final isDesktop = Platform.isWindows || Platform.isLinux || Platform.isMacOS;
    
    try {
      if (isDesktop) {
        // Tìm thư mục project root
        final projectRoot = await _findProjectRoot();
        
        if (projectRoot != null) {
          // Tạo thư mục database trong project
          databaseDir = Directory(path.join(projectRoot.path, 'database'));
          if (!await databaseDir.exists()) {
            await databaseDir.create(recursive: true);
          }
        } else {
          // Fallback: thử dùng Directory.current nếu có pubspec.yaml
          try {
            final currentPubspec = File(path.join(Directory.current.path, 'pubspec.yaml'));
            if (await currentPubspec.exists()) {
              databaseDir = Directory(path.join(Directory.current.path, 'database'));
              if (!await databaseDir.exists()) {
                await databaseDir.create(recursive: true);
              }
            } else {
              throw Exception('Cannot find project root');
            }
          } catch (e) {
            // Fallback về documents directory
            final documentsDirectory = await getApplicationDocumentsDirectory();
            databaseDir = Directory(path.join(documentsDirectory.path, 'database'));
            if (!await databaseDir.exists()) {
              await databaseDir.create(recursive: true);
            }
          }
        }
      } else {
        // Mobile platforms: dùng documents directory
        final documentsDirectory = await getApplicationDocumentsDirectory();
        databaseDir = Directory(path.join(documentsDirectory.path, 'database'));
        if (!await databaseDir.exists()) {
          await databaseDir.create(recursive: true);
        }
      }
      
      final dbPath = path.join(databaseDir.path, _databaseName);
      
      // Tạo database và kiểm tra file đã được tạo chưa
      final db = await openDatabase(
        dbPath,
        version: _databaseVersion,
        onCreate: _onCreate,
        onUpgrade: _onUpgrade,
      );
      
      return db;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> _onCreate(Database db, int version) async {
    try {
    // Table: todos
    await db.execute('''
      CREATE TABLE todos (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        note TEXT,
        is_completed INTEGER NOT NULL DEFAULT 0,
        priority INTEGER NOT NULL DEFAULT 1,
        due_date TEXT,
        created_at TEXT,
        updated_at TEXT
      )
    ''');

    // Table: tags
    await db.execute('''
      CREATE TABLE tags (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        created_at TEXT,
        updated_at TEXT
      )
    ''');

    // Table: todo_tags (many-to-many relationship)
    await db.execute('''
      CREATE TABLE todo_tags (
        todo_id TEXT NOT NULL,
        tag_id TEXT NOT NULL,
        PRIMARY KEY (todo_id, tag_id),
        FOREIGN KEY (todo_id) REFERENCES todos(id) ON DELETE CASCADE,
        FOREIGN KEY (tag_id) REFERENCES tags(id) ON DELETE CASCADE
      )
    ''');

    // Table: expense_categories
    await db.execute('''
      CREATE TABLE expense_categories (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        type TEXT NOT NULL,
        icon TEXT,
        color TEXT,
        created_at TEXT,
        updated_at TEXT
      )
    ''');

    // Table: transactions
    await db.execute('''
      CREATE TABLE transactions (
        id TEXT PRIMARY KEY,
        type TEXT NOT NULL,
        amount REAL NOT NULL,
        note TEXT,
        occurred_at TEXT NOT NULL,
        category_id TEXT,
        created_at TEXT,
        updated_at TEXT,
        FOREIGN KEY (category_id) REFERENCES expense_categories(id) ON DELETE SET NULL
      )
    ''');

    // Table: budgets
    await db.execute('''
      CREATE TABLE budgets (
        id TEXT PRIMARY KEY,
        category_id TEXT NOT NULL,
        period_start TEXT NOT NULL,
        period_end TEXT NOT NULL,
        limit_amount REAL NOT NULL,
        created_at TEXT,
        updated_at TEXT,
        FOREIGN KEY (category_id) REFERENCES expense_categories(id) ON DELETE CASCADE
      )
    ''');

    // Table: events
    await db.execute('''
      CREATE TABLE events (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        target_at TEXT NOT NULL,
        repeat_rule TEXT NOT NULL DEFAULT 'none',
        note TEXT,
        color TEXT,
        icon TEXT,
        created_at TEXT,
        updated_at TEXT
      )
    ''');

    // Table: reminders
    await db.execute('''
      CREATE TABLE reminders (
        id TEXT PRIMARY KEY,
        entity_type TEXT NOT NULL,
        entity_id TEXT NOT NULL,
        remind_at TEXT NOT NULL,
        is_active INTEGER NOT NULL DEFAULT 1,
        created_at TEXT,
        updated_at TEXT
      )
    ''');

    // Indexes for better performance
    await db.execute('CREATE INDEX idx_todos_is_completed ON todos(is_completed)');
    await db.execute('CREATE INDEX idx_todos_due_date ON todos(due_date)');
    await db.execute('CREATE INDEX idx_transactions_type ON transactions(type)');
    await db.execute('CREATE INDEX idx_transactions_occurred_at ON transactions(occurred_at)');
    await db.execute('CREATE INDEX idx_transactions_category_id ON transactions(category_id)');
    await db.execute('CREATE INDEX idx_budgets_category_id ON budgets(category_id)');
    await db.execute('CREATE INDEX idx_budgets_period_start ON budgets(period_start)');
    await db.execute('CREATE INDEX idx_events_target_at ON events(target_at)');
    await db.execute('CREATE INDEX idx_reminders_entity_id ON reminders(entity_id)');
    await db.execute('CREATE INDEX idx_reminders_remind_at ON reminders(remind_at)');
    } catch (e) {
      rethrow;
    }
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // Handle database migrations here
    if (oldVersion < newVersion) {
      // Add migration logic if needed in the future
    }
  }

  // Helper method to get database path (for DB Browser)
  Future<String> getDatabasePath() async {
    Directory databaseDir;
    
    // Chỉ lưu vào project folder trên desktop
    final isDesktop = Platform.isWindows || Platform.isLinux || Platform.isMacOS;
    
    if (isDesktop) {
      // Tìm thư mục project root
      final projectRoot = await _findProjectRoot();
      
      if (projectRoot != null) {
        databaseDir = Directory(path.join(projectRoot.path, 'database'));
        if (!await databaseDir.exists()) {
          await databaseDir.create(recursive: true);
        }
      } else {
        // Fallback: thử dùng Directory.current nếu có pubspec.yaml
        try {
          final currentPubspec = File(path.join(Directory.current.path, 'pubspec.yaml'));
          if (await currentPubspec.exists()) {
            databaseDir = Directory(path.join(Directory.current.path, 'database'));
            if (!await databaseDir.exists()) {
              await databaseDir.create(recursive: true);
            }
          } else {
            throw Exception('Cannot find project root');
          }
        } catch (e) {
          // Fallback về documents directory
          final documentsDirectory = await getApplicationDocumentsDirectory();
          databaseDir = Directory(path.join(documentsDirectory.path, 'database'));
          if (!await databaseDir.exists()) {
            await databaseDir.create(recursive: true);
          }
        }
      }
    } else {
      // Mobile platforms: dùng documents directory
      final documentsDirectory = await getApplicationDocumentsDirectory();
      databaseDir = Directory(path.join(documentsDirectory.path, 'database'));
      if (!await databaseDir.exists()) {
        await databaseDir.create(recursive: true);
      }
    }
    
    return path.join(databaseDir.path, _databaseName);
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }

  // Helper method để copy database từ mobile về project folder (chỉ dùng khi cần)
  // Lưu ý: Chỉ hoạt động khi có quyền truy cập file system
  Future<String?> exportDatabaseToProject() async {
    try {
      final isMobile = Platform.isAndroid || Platform.isIOS;
      if (!isMobile) {
        // Đã ở project folder rồi, không cần export
        return await getDatabasePath();
      }

      // Lấy đường dẫn database hiện tại
      final currentPath = await getDatabasePath();
      final sourceFile = File(currentPath);
      
      if (!await sourceFile.exists()) {
        return null;
      }

      // Tìm project root (từ máy tính, không phải từ device)
      // Lưu ý: Điều này chỉ hoạt động nếu có cách truy cập vào project folder
      // Trong thực tế, cần dùng ADB để pull file
      return currentPath;
    } catch (e) {
      return null;
    }
  }

  // Export database ra Downloads folder hoặc external storage để dễ truy cập
  Future<String?> exportDatabaseToDownloads() async {
    try {
      final sourcePath = await getDatabasePath();
      final sourceFile = File(sourcePath);
      
      if (!await sourceFile.exists()) {
        return null;
      }

      if (Platform.isAndroid) {
        // Trên Android, thử copy ra Downloads folder hoặc external storage
        try {
          // Lấy external storage directory
          final externalDir = await getExternalStorageDirectory();
          if (externalDir == null) {
            return null;
          }

          // Trên Android 10+, việc truy cập Downloads folder bị hạn chế
          // Tốt nhất là copy ra external storage của app và dùng share để người dùng lưu vào Downloads
          
          // Tạo file với timestamp để tránh trùng tên
          final timestamp = DateTime.now().millisecondsSinceEpoch;
          final fileName = 'todo_app_$timestamp.db';
          
          // Copy ra external storage directory của app (có thể truy cập được)
          final appStoragePath = path.join(externalDir.path, fileName);
          
          try {
            await sourceFile.copy(appStoragePath);
            
            // Verify file was copied
            final copiedFile = File(appStoragePath);
            if (await copiedFile.exists()) {
              return appStoragePath;
            } else {
              throw Exception('File was not created successfully');
            }
          } catch (e) {
            // Fallback: copy ra documents directory
            final documentsDir = await getApplicationDocumentsDirectory();
            final exportPath = path.join(documentsDir.path, fileName);
            await sourceFile.copy(exportPath);
            final copiedFile = File(exportPath);
            if (await copiedFile.exists()) {
              return exportPath;
            }
            throw Exception('Failed to export database to any location');
          }
        } catch (e) {
          // Fallback cuối cùng: copy ra documents directory
          final documentsDir = await getApplicationDocumentsDirectory();
          final exportPath = path.join(documentsDir.path, 'todo_app_export.db');
          await sourceFile.copy(exportPath);
          return exportPath;
        }
      } else if (Platform.isIOS) {
        // Trên iOS, copy ra documents directory
        final documentsDir = await getApplicationDocumentsDirectory();
        final exportPath = path.join(documentsDir.path, 'todo_app_export.db');
        await sourceFile.copy(exportPath);
        return exportPath;
      }
      
      return null;
    } catch (e) {
      return null;
    }
  }

  // Get export path info for user
  Future<Map<String, String>> getExportPathInfo() async {
    final exportPath = await exportDatabaseToDownloads();
    if (exportPath == null) {
      return {
        'success': 'false',
        'message': 'Failed to export database',
      };
    }

    String accessInfo = '';
    if (Platform.isAndroid) {
      if (exportPath.contains('Download')) {
        accessInfo = 'File is in Downloads folder. You can access it via:'
            '\n1. File Manager app on your phone'
            '\n2. Connect phone to PC via USB and browse to Downloads folder'
            '\n3. Or use the share button in the app';
      } else {
        accessInfo = 'File is in app storage. Access via:'
            '\n1. File Manager > Android > data > com.khoii.todoapp > files'
            '\n2. Or use ADB: adb pull $exportPath';
      }
    }

    return {
      'success': 'true',
      'path': exportPath,
      'accessInfo': accessInfo,
    };
  }
}

