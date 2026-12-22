abstract final class UaeMobileNumber {
  static String normalize(String phone) {
    final compact = phone.replaceAll(RegExp(r'[\s()-]'), '');
    if (compact.startsWith('05')) return '+971${compact.substring(1)}';
    if (compact.startsWith('00971')) return '+${compact.substring(2)}';
    if (compact.startsWith('971')) return '+$compact';
    return compact;
  }

  static bool isValid(String phone) =>
      RegExp(r'^\+9715[024568]\d{7}$').hasMatch(normalize(phone));
}
