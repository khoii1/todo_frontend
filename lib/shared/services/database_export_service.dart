import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:share_plus/share_plus.dart';
import '../../data/datasources/local/database_helper.dart';
import '../../initializer/injection.dart';

class DatabaseExportService {
  static final DatabaseExportService _instance = DatabaseExportService._internal();
  factory DatabaseExportService() => _instance;
  DatabaseExportService._internal();

  /// Export database và trả về thông tin về đường dẫn
  Future<Map<String, dynamic>> exportDatabase() async {
    try {
      final dbHelper = getIt<DatabaseHelper>();
      final exportPath = await dbHelper.exportDatabaseToDownloads();
      
      if (exportPath == null) {
        return {
          'success': false,
          'message': 'Không thể export database. Vui lòng thử lại.',
        };
      }

      // Lấy thông tin file
      final file = File(exportPath);
      final fileSize = await file.length();
      final fileSizeMB = (fileSize / (1024 * 1024)).toStringAsFixed(2);

      String accessInfo = '';
      if (Platform.isAndroid) {
        if (exportPath.contains('Download')) {
          accessInfo = 'File đã được lưu vào thư mục Downloads.\n'
              'Bạn có thể:\n'
              '1. Mở File Manager trên điện thoại\n'
              '2. Vào thư mục Downloads\n'
              '3. Tìm file todo_app.db\n'
              '4. Copy file này về máy tính qua USB';
        } else {
          accessInfo = 'File đã được tạo thành công!\n\n'
              'Để lưu file vào Downloads hoặc gửi về máy tính:\n'
              '👉 Nhấn nút "Chia sẻ" bên dưới\n'
              '👉 Chọn "Lưu vào Files" hoặc "Save to Downloads"\n'
              '👉 Hoặc gửi qua Email/Google Drive\n\n'
              'Hoặc dùng ADB:\n'
              'adb pull $exportPath';
        }
      }

      return {
        'success': true,
        'path': exportPath,
        'size': fileSizeMB,
        'accessInfo': accessInfo,
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Lỗi khi export database: $e',
      };
    }
  }

  /// Share database file (dùng share_plus)
  Future<bool> shareDatabase() async {
    try {
      final dbHelper = getIt<DatabaseHelper>();
      final exportPath = await dbHelper.exportDatabaseToDownloads();
      
      if (exportPath == null) {
        return false;
      }

      final file = File(exportPath);
      if (!await file.exists()) {
        return false;
      }

      final xFile = XFile(exportPath);
      await Share.shareXFiles([xFile], text: 'Todo App Database Export');
      return true;
    } catch (e) {
      return false;
    }
  }
}

