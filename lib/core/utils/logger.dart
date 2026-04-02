import 'package:flutter/foundation.dart';
import 'dart:developer' as dev;

class AppLogger {
  static void info(Object? message, {String name = 'INFO'}) {
    if (kDebugMode) {
      dev.log(message.toString(), name: name);
    }
  }

  static void warning(Object? message, {String name = 'WARNING'}) {
    if (kDebugMode) {
      dev.log(message.toString(), name: name);
    }
  }

  static void error(Object? message, {Object? error, StackTrace? stackTrace, String name = 'ERROR'}) {
    if (kDebugMode) {
      dev.log(message.toString(), error: error, stackTrace: stackTrace, name: name);
    }
  }

  static void debug(Object? message, {String name = 'DEBUG'}) {
    if (kDebugMode) {
      dev.log(message.toString(), name: name);
    }
  }
}

