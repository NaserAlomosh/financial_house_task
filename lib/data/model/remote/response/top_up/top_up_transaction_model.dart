import 'package:financial_house_task/data/base/base_transform_response_model.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/top_up_transaction_entity_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'top_up_transaction_model.g.dart';

@JsonSerializable()
class TopUpTransactionModel
    extends BaseTransformResponseModel<TopUpTransactionEntityResponse> {
  const TopUpTransactionModel({
    required this.beneficiaryId,
    required this.amountFils,
    required this.feeFils,
    required this.createdAt,
  });

  factory TopUpTransactionModel.fromJson(Map<String, dynamic> json) =>
      _$TopUpTransactionModelFromJson(json);

  final String beneficiaryId;
  final int amountFils;
  final int feeFils;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => _$TopUpTransactionModelToJson(this);

  @override
  TopUpTransactionEntityResponse toEntity() => TopUpTransactionEntityResponse(
    beneficiaryId: beneficiaryId,
    amountFils: amountFils,
    feeFils: feeFils,
    createdAt: createdAt,
  );
}
