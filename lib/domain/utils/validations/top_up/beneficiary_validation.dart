import 'package:financial_house_task/domain/constants/top_up_limits.dart';
import 'package:financial_house_task/domain/utils/validations/top_up/uae_mobile_number.dart';
import 'package:flutter/widgets.dart' show StringCharacters;

class BeneficiaryValidation {
  static String? nickname(String? value) {
    final nickname = value?.trim() ?? '';
    if (nickname.isEmpty) return 'Enter a nickname.';
    if (nickname.characters.length > TopUpLimits.maximumNicknameLength) {
      return 'Use up to ${TopUpLimits.maximumNicknameLength} characters.';
    }
    return null;
  }

  static String? phoneNumber(String? value) =>
      UaeMobileNumber.isValid(value ?? '')
      ? null
      : 'Enter a valid UAE mobile number.';
}
