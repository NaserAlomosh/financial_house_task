import 'package:dio/dio.dart';
import 'package:financial_house_task/domain/base/error/app_error.dart';

class ErrorHandler {
  ErrorHandler._();

  static const _unavailable =
      'The service is unavailable. Refresh to check the latest data.';
  static const _connectionInterrupted =
      'Connection interrupted. Refresh to check the latest data before trying again.';
  static const _invalidResponse = 'The service returned an invalid response.';

  static AppError handle(Object error) {
    if (error is DioException) {
      if (error.type == DioExceptionType.badResponse) {
        return fromHttpStatusCode(
          error.response?.statusCode,
          originalError: error,
        );
      }
      final message = switch (error.type) {
        DioExceptionType.connectionError ||
        DioExceptionType.connectionTimeout ||
        DioExceptionType.sendTimeout ||
        DioExceptionType.receiveTimeout => _connectionInterrupted,
        DioExceptionType.cancel => 'The request was cancelled.',
        _ => _unavailable,
      };
      return AppError(
        message: message,
        statusCode: error.response?.statusCode,
        originalError: error,
      );
    }

    return AppError(
      message: error is FormatException || error is TypeError
          ? _invalidResponse
          : _unavailable,
      originalError: error,
    );
  }

  static AppError fromHttpStatusCode(
    int? statusCode, {
    Object? originalError,
  }) => AppError(
    message: statusCode == 408 ? _connectionInterrupted : _unavailable,
    statusCode: statusCode,
    originalError: originalError,
  );
}
