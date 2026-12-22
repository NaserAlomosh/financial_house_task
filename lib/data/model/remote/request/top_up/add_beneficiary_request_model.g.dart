// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_beneficiary_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddBeneficiaryRequestModel _$AddBeneficiaryRequestModelFromJson(
  Map<String, dynamic> json,
) => AddBeneficiaryRequestModel(
  userId: json['userId'] as String,
  nickname: json['nickname'] as String,
  phoneNumber: json['phoneNumber'] as String,
  isActive: json['isActive'] as bool,
);

Map<String, dynamic> _$AddBeneficiaryRequestModelToJson(
  AddBeneficiaryRequestModel instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'nickname': instance.nickname,
  'phoneNumber': instance.phoneNumber,
  'isActive': instance.isActive,
};
