import 'package:financial_house_task/data/base/base_transform_response_model.dart';
import 'package:financial_house_task/data/model/remote/response/top_up/top_up_transaction_model.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/wallet_entity_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'wallet_model.g.dart';

@JsonSerializable(explicitToJson: true)
class WalletModel extends BaseTransformResponseModel<WalletEntityResponse> {
  const WalletModel({
    required this.balanceFils,
    required this.isVerified,
    required this.feeFils,
    required this.options,
    required this.transactions,
  });

  factory WalletModel.fromJson(Map<String, dynamic> json) =>
      _$WalletModelFromJson(json);

  final int balanceFils;
  final bool isVerified;

  @JsonKey(name: 'topUpFeeFils')
  final int feeFils;

  @JsonKey(name: 'topUpOptionsFils')
  final List<int> options;

  final List<TopUpTransactionModel> transactions;

  Map<String, dynamic> toJson() => _$WalletModelToJson(this);

  @override
  WalletEntityResponse toEntity() => WalletEntityResponse(
    balanceFils: balanceFils,
    isVerified: isVerified,
    feeFils: feeFils,
    options: List<int>.of(options),
    transactions: transactions.map((item) => item.toEntity()).toList(),
  );
}
