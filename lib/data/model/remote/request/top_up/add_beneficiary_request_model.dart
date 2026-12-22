import 'package:json_annotation/json_annotation.dart';

part 'add_beneficiary_request_model.g.dart';

@JsonSerializable()
class AddBeneficiaryRequestModel {
  const AddBeneficiaryRequestModel({
    required this.userId,
    required this.nickname,
    required this.phoneNumber,
    required this.isActive,
  });

  factory AddBeneficiaryRequestModel.fromJson(Map<String, dynamic> json) =>
      _$AddBeneficiaryRequestModelFromJson(json);

  final String userId;
  final String nickname;
  final String phoneNumber;
  final bool isActive;

  Map<String, dynamic> toJson() => _$AddBeneficiaryRequestModelToJson(this);
}
