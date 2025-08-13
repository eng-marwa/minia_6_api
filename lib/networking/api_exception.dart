import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String? message;
  final int? statusCode;

  ApiException({this.message, this.statusCode});
}

ApiException handleDioError(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
      return ApiException(
        message: 'Connection timeout. Please try again later.',
      );
    case DioExceptionType.sendTimeout:
      return ApiException(message: 'Send timeout. Please try again later.');
    case DioExceptionType.receiveTimeout:
      return ApiException(message: 'Receive timeout. Please try again later.');
    case DioExceptionType.badResponse:
      return ApiException(
        message: '${e.response?.statusMessage} (${e.response?.statusCode})',
      );
    case DioExceptionType.cancel:
      return ApiException(message: 'Request cancelled.');
    case DioExceptionType.unknown:
    default:
      return ApiException(message: 'An unknown error occurred: ${e.message}');
  }
}
