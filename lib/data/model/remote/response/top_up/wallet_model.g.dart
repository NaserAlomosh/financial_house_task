// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WalletModel _$WalletModelFromJson(Map<String, dynamic> json) => WalletModel(
  balanceFils: (json['balanceFils'] as num).toInt(),
  isVerified: json['isVerified'] as bool,
  feeFils: (json['topUpFeeFils'] as num).toInt(),
  options: (json['topUpOptionsFils'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
  transactions: (json['transactions'] as List<dynamic>)
      .map((e) => TopUpTransactionModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$WalletModelToJson(WalletModel instance) =>
    <String, dynamic>{
      'balanceFils': instance.balanceFils,
      'isVerified': instance.isVerified,
      'topUpFeeFils': instance.feeFils,
      'topUpOptionsFils': instance.options,
      'transactions': instance.transactions.map((e) => e.toJson()).toList(),
    };
