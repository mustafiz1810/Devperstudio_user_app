import 'package:dio/dio.dart';
import 'package:recase/recase.dart';

import 'logger.dart';

class ExceptionMessageUtils {
  ExceptionMessageUtils._();

  static String getMessage(dynamic error) {
    String message = "";
    if (error is String) {
      message = error;
    }
    if (error is DioException && error.response?.data is Map) {
      logger.e(error.response?.data);
      message = error.response?.data["message"]?.toString() ??
          error.type.name.titleCase;
    } else {
      message = "Something went wrong";
    }
    return message;
  }
}
