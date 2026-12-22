import 'package:dio/dio.dart';
import 'package:financial_house_task/data/service/remote/api_service.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

@module
abstract class RemoteModule {
  @Named('mockUserId')
  String get mockUserId =>
      const String.fromEnvironment('MOCK_USER_ID', defaultValue: '1');

  @lazySingleton
  Dio dio() {
    const url = String.fromEnvironment(
      'MOCK_API_URL',
      defaultValue: 'https://6b2a50ba9778255df6347e97.mockapi.io/api/v1/',
    );
    final dio = Dio(
      BaseOptions(
        baseUrl: url.endsWith('/') ? url : '$url/',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 10),
      ),
    );
    if (kDebugMode) {
      dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          responseHeader: true,
          responseBody: true,
          logPrint: (message) => debugPrint(message.toString()),
        ),
      );
    }
    return dio;
  }

  @lazySingleton
  ApiService apiService(Dio dio) => ApiService(dio);
}
