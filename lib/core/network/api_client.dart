// lib/core/network/api_client.dart
import 'package:dio/dio.dart';
import '../errors/failure.dart';

class ApiClient {
  final Dio _dio;
  ApiClient(this._dio);

  Future<T> get<T>(String path, {Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.get<T>(path, queryParameters: queryParameters);
      return response.data!;
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  Future<T> post<T>(String path, {dynamic data}) async {
    try {
      final response = await _dio.post<T>(path, data: data);
      return response.data!;
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  Failure _handleDioException(DioException error) {
    if (error.type == DioExceptionType.connectionTimeout || error.type == DioExceptionType.receiveTimeout) {
      return const NetworkFailure('Connection timed out');
    }
    if (error.response != null) {
      final statusCode = error.response?.statusCode;
      if (statusCode == 401) return const UnauthorizedFailure();
      if (statusCode == 403) return const ForbiddenFailure();
      if (statusCode == 404) return const NotFoundFailure();
      return ServerFailure(error.message ?? 'Server error occurred');
    }
    return const NetworkFailure();
  }
}
