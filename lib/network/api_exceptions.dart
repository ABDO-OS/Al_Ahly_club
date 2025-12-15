import 'package:dio/dio.dart';

import 'api_error.dart';

class ApiExceptions {
  static ApiError handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return ApiError(message: 'bad connection');
      case DioExceptionType.badResponse:
        return ApiError(message: 'something went wrong');
      case DioExceptionType.sendTimeout:
        return ApiError(message: 'time out, try again');
      default:
        return ApiError(message: 'somenthing went wrong');
    }
  }
}
