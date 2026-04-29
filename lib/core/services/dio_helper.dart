import 'package:dio/dio.dart';
import '../constants/api_constants.dart';
import 'cache_helper.dart';

class DioHelper {
  static late Dio dio;

  static void init() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        receiveDataWhenStatusError: true,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );
  }

  static String? get savedToken =>
      CacheHelper.getData(key: 'token');

  static void removeToken() {
    dio.options.headers.remove('Authorization');
  }

  static void _setToken(String? token) {
    final usedToken = token ?? savedToken;

    if (usedToken != null) {
      dio.options.headers['Authorization'] =
      'Bearer $usedToken';
    } else {
      dio.options.headers.remove('Authorization');
    }
  }

  /// ================= GET =================
  static Future<Response> getData({
    required String url,
    Map<String, dynamic>? query,
    String? token,
  }) async {
    _setToken(token);

    return await dio.get(
      url,
      queryParameters: query,
    );
  }

  /// ================= POST =================
  static Future<Response> postData({
    required String url,
    dynamic data,
    Map<String, dynamic>? query,
    String? token,
  }) async {
    _setToken(token);

    return await dio.post(
      url,
      data: data,
      queryParameters: query,
    );
  }

  /// ================= PUT =================
  static Future<Response> putData({
    required String url,
    dynamic data,
    Map<String, dynamic>? query,
    String? token,
  }) async {
    _setToken(token);

    return await dio.put(
      url,
      data: data,
      queryParameters: query,
    );
  }

  /// ================= DELETE =================
  static Future<Response> deleteData({
    required String url,
    dynamic data,
    Map<String, dynamic>? query,
    String? token,
  }) async {
    _setToken(token);

    return await dio.delete(
      url,
      data: data,
      queryParameters: query,
    );
  }
}