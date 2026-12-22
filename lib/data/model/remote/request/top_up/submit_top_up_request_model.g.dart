// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_top_up_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubmitTopUpRequestModel _$SubmitTopUpRequestModelFromJson(
  Map<String, dynamic> json,
) => SubmitTopUpRequestModel(
  balanceFils: (json['balanceFils'] as num).toInt(),
  transactions: (json['transactions'] as List<dynamic>)
      .map(
        (e) => TopUpTransactionRequestModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
);

Map<String, dynamic> _$SubmitTopUpRequestModelToJson(
  SubmitTopUpRequestModel instance,
) => <String, dynamic>{
  'balanceFils': instance.balanceFils,
  'transactions': instance.transactions.map((e) => e.toJson()).toList(),
};
