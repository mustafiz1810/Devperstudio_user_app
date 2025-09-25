import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as path;

import '../../screen/auth/login/login_logic.dart';
import '../logger.dart';

export 'package:dio/dio.dart';

class ApiClient {
  final _dio = Dio();
  static final ApiClient _apiClient = ApiClient._internal();

  ApiClient._internal() {
    // _dio.interceptors.add(PrettyDioLogger());
    // if (!kIsWeb) {
    //   (_dio.httpClientAdapter as DefaultHttpClientAdapter).onHttpClientCreate =
    //       (HttpClient client) {
    //     client.badCertificateCallback =
    //         (X509Certificate cert, String host, int port) => true;
    //     return client;
    //   };
    // }
  }

  factory ApiClient() {
    return _apiClient;
  }

  Future<Response> get<T>(
    String url, {
    Options? options,
    Map<String, dynamic>? queryParameters,
  }) async {
    _dio.options.headers = await getHeaders();
    return _dio.get<T>(
      url,
      options: options,
      queryParameters: queryParameters,
    );
  }

  Future<Response> post(
    String url, {
    required dynamic data,
    CancelToken? cancelToken,
    void Function(int, int)? onSendProgress,
    void Function(int, int)? onReceiveProgress,
  }) async {
    _dio.options.headers = await getHeaders();
    return _dio.post(
      url,
      data: data,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
      cancelToken: cancelToken,
    );
  }

  Future<Response> put(
    String url, {
    required dynamic data,
    CancelToken? cancelToken,
    void Function(int, int)? onSendProgress,
    void Function(int, int)? onReceiveProgress,
  }) async {
    _dio.options.headers = await getHeaders();
    return _dio.put(
      url,
      data: data,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
      cancelToken: cancelToken,
    );
  }

  Future<Response> delete(String url, {Map<String, dynamic>? body}) async {
    return _dio.delete(url, data: body);
  }

  static Future<Map<String, String>> getHeaders() async {
    Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    String? token = await AuthService.getAuthToken();

    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  Future<FileUploadResponse?> uploadFile({
    required String uploadUrl,
    required String filePath,
    bool replace = false,
  }) async {
    try {
      Map<String, dynamic> mapData = {
        'file': await MultipartFile.fromFile(
          filePath,
          filename: path.basename(filePath),
        ),
      };
      if (replace) {
        mapData['replace'] = "yes";
      }
      var formData = FormData.fromMap(mapData);

      _dio.options.headers = await getHeaders();
      Response response = await _dio.post(uploadUrl, data: formData);
      return FileUploadResponse.fromJson(response.data);
    } catch (e) {
      logger.e(e);
      return null;
    }
  }

  Future<FileUploadResponse?> uploadBytesFile({
    required String uploadUrl,
    required Uint8List fileBytes,
    required String fileName,
    bool replace = false,
  }) async {
    try {
      Map<String, dynamic> mapData = {
        'file': MultipartFile.fromBytes(
          fileBytes,
          filename: replaceSpecialCharFormFileName(fileName),
          // contentType: MediaType(),
        ),
      };
      if (replace) {
        mapData['replace'] = "yes";
      }
      var formData = FormData.fromMap(mapData);

      _dio.options.headers = await getHeaders();
      Response response = await _dio.post(uploadUrl, data: formData);
      return FileUploadResponse.fromJson(response.data);
    } catch (e) {
      logger.e(e);
      return null;
    }
  }
}

class FileUploadResponse {
  FileUploadResponse({
    this.isRemoved = false,
    this.name,
    this.relatedId,
    this.user,
    this.id,
    this.url,
  });

  bool isRemoved;
  String? name;
  String? relatedId;
  String? user;
  String? id;
  String? url;

  factory FileUploadResponse.fromJson(Map<String, dynamic> json) =>
      FileUploadResponse(
        isRemoved: json["isRemoved"],
        name: json["name"],
        relatedId: json["relatedId"],
        user: json["user"],
        id: json["id"],
        url: json["url"],
      );

  @override
  String toString() {
    return 'FileUploadResponse{isRemoved: $isRemoved, name: $name, relatedId: $relatedId, user: $user, id: $id, url: $url}';
  }
}

String replaceSpecialCharFormFileName(String fileName) {
  var regexp = RegExp(r"[^a-zA-Z0-9_.-s]");
  return fileName.replaceAll(regexp, "_").replaceAll(" ", "");
}
