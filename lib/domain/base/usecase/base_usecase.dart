import 'package:financial_house_task/domain/base/api_result/api_result.dart';
import 'package:financial_house_task/domain/base/entity/base_response_entity.dart';
import 'package:financial_house_task/domain/base/usecase/base_usecase_params.dart';

abstract class BaseRemoteUsecase<Response, Request extends BaseUsecaseParams> {
  const BaseRemoteUsecase();
  Future<ApiResult<BaseResponseEntity<Response>>> call(Request params);
}
