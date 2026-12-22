import 'package:financial_house_task/data/model/remote/request/top_up/edit_beneficiary_request_model.dart';
import 'package:dio/dio.dart';
import 'package:financial_house_task/data/model/remote/request/top_up/add_beneficiary_request_model.dart';
import 'package:financial_house_task/data/model/remote/request/top_up/submit_top_up_request_model.dart';
import 'package:financial_house_task/data/model/remote/response/top_up/beneficiary_model.dart';
import 'package:financial_house_task/data/model/remote/response/top_up/wallet_model.dart';
import 'package:retrofit/retrofit.dart';

part 'api_service.g.dart';

@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio) = _ApiService;

  @GET('users/{id}')
  Future<HttpResponse<WalletModel>> getWallet(@Path('id') String id);

  @GET('beneficiaries')
  Future<HttpResponse<List<BeneficiaryModel>>> getBeneficiaries(
    @Query('userId') String userId,
    @Query('isActive') bool isActive,
  );

  @POST('beneficiaries')
  Future<HttpResponse<BeneficiaryModel>> addBeneficiary(
    @Body() AddBeneficiaryRequestModel request,
  );

  @PUT('beneficiaries/{id}')
  Future<HttpResponse<BeneficiaryModel>> editBeneficiary(
    @Path('id') String id,
    @Body() EditBeneficiaryRequestModel request,
  );

  @DELETE('beneficiaries/{id}')
  Future<HttpResponse<void>> deleteBeneficiary(@Path('id') String id);

  @PUT('users/{id}')
  Future<HttpResponse<WalletModel>> updateWallet(
    @Path('id') String id,
    @Body() SubmitTopUpRequestModel request,
  );
}
