import 'dart:math' as math;

import 'package:financial_house_task/domain/constants/top_up_limits.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/wallet_entity_response.dart';
import 'package:financial_house_task/domain/utils/formatters/aed_formatter.dart';

abstract final class TopUpValidation {
  static bool canAfford(WalletEntityResponse wallet, int amount) =>
      amount + wallet.feeFils <= wallet.balanceFils;

  static ({int beneficiaryFils, int totalFils}) monthlyRemaining({
    required WalletEntityResponse wallet,
    required String beneficiaryId,
    required DateTime now,
  }) {
    final month = now.toUtc().add(const Duration(hours: 4));
    var total = 0;
    var beneficiaryTotal = 0;
    for (final transaction in wallet.transactions) {
      final date = transaction.createdAt.toUtc().add(const Duration(hours: 4));
      if (date.year != month.year || date.month != month.month) continue;
      total += transaction.amountFils;
      if (transaction.beneficiaryId == beneficiaryId) {
        beneficiaryTotal += transaction.amountFils;
      }
    }

    return (
      beneficiaryFils: math.max(
        0,
        _beneficiaryLimit(wallet) - beneficiaryTotal,
      ),
      totalFils: math.max(0, TopUpLimits.monthlyTotalFils - total),
    );
  }

  static String? validate({
    required WalletEntityResponse wallet,
    required String beneficiaryId,
    required int amount,
    required DateTime now,
  }) {
    if (!wallet.options.contains(amount)) {
      return 'Choose one of the available amounts.';
    }
    if (!canAfford(wallet, amount)) {
      return 'Your balance must cover the amount and ${aed(wallet.feeFils)} fee.';
    }

    final remaining = monthlyRemaining(
      wallet: wallet,
      beneficiaryId: beneficiaryId,
      now: now,
    );
    if (amount > remaining.beneficiaryFils) {
      return 'This top-up exceeds the ${aed(_beneficiaryLimit(wallet))} monthly limit for this beneficiary.';
    }
    if (amount > remaining.totalFils) {
      return 'This top-up exceeds your ${aed(TopUpLimits.monthlyTotalFils)} monthly limit.';
    }
    return null;
  }

  static int _beneficiaryLimit(WalletEntityResponse wallet) => wallet.isVerified
      ? TopUpLimits.verifiedMonthlyPerBeneficiaryFils
      : TopUpLimits.unverifiedMonthlyPerBeneficiaryFils;
}
