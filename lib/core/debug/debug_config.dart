import 'package:flutter/foundation.dart';

class DebugConfig {
  static void init() {
    if (kDebugMode) {
      // Configuración específica para debug
      debugPrint = (String? message, {int? wrapWidth}) {
        if (message != null) {
          print('📝 DEBUG: $message');
        }
      };
    }
  }

  static void log(String message) {
    if (kDebugMode && message.isNotEmpty) {
      print('📝 LOG: $message');
    }
  }

  static void error(String message, [dynamic error, StackTrace? stackTrace]) {
    if (kDebugMode && message.isNotEmpty) {
      print('❌ ERROR: $message');
      if (error != null) {
        print('   Error: $error');
      }
      if (stackTrace != null) {
        print('   Stack: $stackTrace');
      }
    }
  }
}
