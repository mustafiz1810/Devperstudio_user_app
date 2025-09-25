import 'package:dio/dio.dart' as dio;
import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

Logger logger = Logger(
  filter: _AppLogFilter(),
  printer: PrettyPrinter(
    printTime: false,
    colors: false,
    printEmojis: false,

    // methodCount: 1,
  ),
);

printResponse(dio.Response response) {
  logger.d({
    "statusCode": response.statusCode,
    "data": response.data,
  });
}

class _AppLogFilter extends LogFilter {
  @override
  bool shouldLog(LogEvent event) {
    return !kReleaseMode;
  }
}
