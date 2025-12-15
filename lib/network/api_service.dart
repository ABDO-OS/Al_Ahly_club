import 'package:dio/dio.dart';

import 'api_exceptions.dart';
import 'dio_client.dart';

class ApiService {
  final DioClient _dioClient = DioClient();

  //CRUD

  //get
  Future<dynamic> get(String endpoint) async {
    try {
      final response = await _dioClient.dio.get(endpoint);
      return response;
    } on DioException catch (e) {
      return ApiExceptions.handleError(e);
    }
  }

  //post
  Future<dynamic> post(String endpoint, Map<String, dynamic> body) async {
    try {
      final response = await _dioClient.dio.post(endpoint, data: body);
      return response;
    } on DioException catch (e) {
      return ApiExceptions.handleError(e);
    }
  }

  //put
  Future<dynamic> put(String endpoint, Map<String, dynamic> body) async {
    try {
      final response = await _dioClient.dio.put(endpoint, data: body);
      return response;
    } on DioException catch (e) {
      return ApiExceptions.handleError(e);
    }
  }

  //delete
  Future<dynamic> dalete(String endpoint, Map<String, dynamic> body) async {
    try {
      final response = await _dioClient.dio.delete(endpoint, data: body);
      return response;
    } on DioException catch (e) {
      return ApiExceptions.handleError(e);
    }
  }
}
