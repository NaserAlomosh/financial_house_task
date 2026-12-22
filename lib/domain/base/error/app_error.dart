class AppError {
  const AppError({required this.message, this.statusCode, this.originalError});
  final String message;
  final int? statusCode;
  final Object? originalError;

  @override
  String toString() => message;
}
