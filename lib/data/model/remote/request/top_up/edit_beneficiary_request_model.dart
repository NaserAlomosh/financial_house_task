import 'package:json_annotation/json_annotation.dart';

part 'edit_beneficiary_request_model.g.dart';

@JsonSerializable(createFactory: false)
class EditBeneficiaryRequestModel {
  const EditBeneficiaryRequestModel({required this.nickname});

  final String nickname;

  Map<String, dynamic> toJson() => _$EditBeneficiaryRequestModelToJson(this);
}
