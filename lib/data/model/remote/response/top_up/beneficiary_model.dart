import 'package:financial_house_task/data/base/base_transform_response_model.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/beneficiary_entity_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'beneficiary_model.g.dart';

@JsonSerializable()
class BeneficiaryModel
    extends BaseTransformResponseModel<BeneficiaryEntityResponse> {
  const BeneficiaryModel({
    required this.id,
    required this.nickname,
    required this.phoneNumber,
  });

  factory BeneficiaryModel.fromJson(Map<String, dynamic> json) =>
      _$BeneficiaryModelFromJson(json);

  final String id;
  final String nickname;
  final String phoneNumber;

  Map<String, dynamic> toJson() => _$BeneficiaryModelToJson(this);

  @override
  BeneficiaryEntityResponse toEntity() => BeneficiaryEntityResponse(
    id: id,
    nickname: nickname,
    phoneNumber: phoneNumber,
  );
}
