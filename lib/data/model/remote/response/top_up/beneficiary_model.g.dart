// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'beneficiary_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BeneficiaryModel _$BeneficiaryModelFromJson(Map<String, dynamic> json) =>
    BeneficiaryModel(
      id: json['id'] as String,
      nickname: json['nickname'] as String,
      phoneNumber: json['phoneNumber'] as String,
    );

Map<String, dynamic> _$BeneficiaryModelToJson(BeneficiaryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nickname': instance.nickname,
      'phoneNumber': instance.phoneNumber,
    };
