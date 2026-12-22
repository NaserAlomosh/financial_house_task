import 'package:financial_house_task/domain/entity/remote/response/top_up/top_up_transaction_entity_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'top_up_transaction_request_model.g.dart';

@JsonSerializable()
class TopUpTransactionRequestModel {
  const TopUpTransactionRequestModel({
    required this.beneficiaryId,
    required this.amountFils,
    required this.feeFils,
    required this.createdAt,
  });

  factory TopUpTransactionRequestModel.fromJson(Map<String, dynamic> json) =>
      _$TopUpTransactionRequestModelFromJson(json);

  factory TopUpTransactionRequestModel.fromEntity(
    TopUpTransactionEntityResponse transaction,
  ) => TopUpTransactionRequestModel(
    beneficiaryId: transaction.beneficiaryId,
    amountFils: transaction.amountFils,
    feeFils: transaction.feeFils,
    createdAt: transaction.createdAt.toUtc(),
  );

  final String beneficiaryId;
  final int amountFils;
  final int feeFils;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => _$TopUpTransactionRequestModelToJson(this);
}
