import 'package:financial_house_task/data/base/base_transform_response_model.dart';
import 'package:financial_house_task/data/networking/error/error_handler.dart';
import 'package:financial_house_task/domain/base/api_result/api_result.dart';
import 'package:financial_house_task/domain/base/entity/base_response_entity.dart';
import 'package:retrofit/dio.dart';

class SafeRequest {
  SafeRequest._();

  static Future<ApiResult<BaseResponseEntity<E>>> execute<E>({
    required Future<HttpResponse<BaseTransformResponseModel<E>>> Function()
    request,
  }) => _execute(request: request, transform: (model) => model.toEntity());

  static Future<ApiResult<BaseResponseEntity<List<E>>>> executeList<E>({
    required Future<HttpResponse<List<BaseTransformResponseModel<E>>>>
    Function()
    request,
  }) => _execute(
    request: request,
    transform: (models) =>
        models.map((model) => model.toEntity()).toList(growable: false),
  );

  static Future<ApiResult<BaseResponseEntity<void>>> executeVoid({
    required Future<HttpResponse<void>> Function() request,
  }) => _execute<void, void>(request: request, transform: (_) {});

  static Future<ApiResult<BaseResponseEntity<E>>> _execute<M, E>({
    required Future<HttpResponse<M>> Function() request,
    required E Function(M model) transform,
  }) async {
    try {
      final response = await request();
      final statusCode = response.response.statusCode;
      if (statusCode == null || statusCode < 200 || statusCode >= 300) {
        return ApiResult.failure(
          ErrorHandler.fromHttpStatusCode(
            statusCode,
            originalError: response.response,
          ),
        );
      }
      return ApiResult.success(
        BaseResponseEntity<E>(content: transform(response.data)),
      );
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
