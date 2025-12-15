import 'package:dio/dio.dart';

class DioClient {
  final Dio _dio = Dio(BaseOptions(baseUrl: "", headers: {'TEST': 'TEST'}));

  DioClient() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = "body";
          if (token != null && token.isNotEmpty) {
            options.headers["Authorization"] = 'Bearer = $token';
          }
          return handler.next(options);
        },
      ),
    );
  }
  Dio get dio => _dio;
}
