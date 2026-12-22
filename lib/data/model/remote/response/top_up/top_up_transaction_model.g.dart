// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'top_up_transaction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TopUpTransactionModel _$TopUpTransactionModelFromJson(
  Map<String, dynamic> json,
) => TopUpTransactionModel(
  beneficiaryId: json['beneficiaryId'] as String,
  amountFils: (json['amountFils'] as num).toInt(),
  feeFils: (json['feeFils'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$TopUpTransactionModelToJson(
  TopUpTransactionModel instance,
) => <String, dynamic>{
  'beneficiaryId': instance.beneficiaryId,
  'amountFils': instance.amountFils,
  'feeFils': instance.feeFils,
  'createdAt': instance.createdAt.toIso8601String(),
};
