import 'dart:io';
import 'package:flutter/services.dart';
import 'package:logging/logging.dart';
import 'package:path_provider/path_provider.dart';

class LoggerService {
  static final Logger _logger = Logger('AppLogger');

  LoggerService() {
    _setupLogger();
  }

  void _setupLogger() {
    Logger.root.level = Level.ALL;
    Logger.root.onRecord.listen((record) async {
      final message = '${record.time}: ${record.level.name}: ${record.message}';
      // Log to console
      print(message);
      // Log to file
      await _logToFile(message);
    });
  }

  Future<void> _logToFile(String message) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/app_log.txt');
      await file.writeAsString('$message\n', mode: FileMode.append);
    } catch (e) {
      print('Failed to write log to file: $e');
    }
  }

  void logError(String message, [Object? error, StackTrace? stackTrace]) {
    _logger.severe(message, error, stackTrace);
  }

  void logInfo(String message) {
    _logger.info(message);
  }
}