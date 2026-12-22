import 'package:financial_house_task/data/model/remote/request/top_up/top_up_transaction_request_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'submit_top_up_request_model.g.dart';

@JsonSerializable(explicitToJson: true)
class SubmitTopUpRequestModel {
  const SubmitTopUpRequestModel({
    required this.balanceFils,
    required this.transactions,
  });

  factory SubmitTopUpRequestModel.fromJson(Map<String, dynamic> json) =>
      _$SubmitTopUpRequestModelFromJson(json);

  final int balanceFils;
  final List<TopUpTransactionRequestModel> transactions;

  Map<String, dynamic> toJson() => _$SubmitTopUpRequestModelToJson(this);
}
