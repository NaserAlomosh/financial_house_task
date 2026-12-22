import 'package:financial_house_task/domain/entity/remote/response/top_up/top_up_transaction_entity_response.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/wallet_entity_response.dart';
import 'package:financial_house_task/domain/utils/validations/top_up/top_up_validation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final now = DateTime.utc(2026, 12, 15);

  test('allows top-up when balance covers the amount and fee exactly', () {
    final error = _validate(_wallet(balance: 5300), now);

    expect(error, isNull);
  });

  test('rejects top-up when balance is one fils short', () {
    final error = _validate(_wallet(balance: 5299), now);

    expect(error, contains('balance'));
  });

  test('allows exactly AED 500 for an unverified beneficiary', () {
    expect(
      _validate(_wallet(transactions: [_transaction('1', 45000, now)]), now),
      isNull,
    );
    expect(
      _validate(_wallet(transactions: [_transaction('1', 45001, now)]), now),
      contains('AED 500.00'),
    );
  });

  test('allows exactly AED 1000 for a verified beneficiary', () {
    expect(
      _validate(
        _wallet(verified: true, transactions: [_transaction('1', 95000, now)]),
        now,
      ),
      isNull,
    );
    expect(
      _validate(
        _wallet(verified: true, transactions: [_transaction('1', 95001, now)]),
        now,
      ),
      contains('AED 1000.00'),
    );
  });

  test('applies the combined limit across beneficiaries', () {
    expect(
      _validate(_wallet(transactions: [_transaction('2', 295000, now)]), now),
      isNull,
    );
    expect(
      _validate(_wallet(transactions: [_transaction('2', 295001, now)]), now),
      contains('AED 3000.00'),
    );
  });

  test('counts principal in the UAE calendar month', () {
    final wallet = _wallet(
      transactions: [
        _transaction('1', 10000, DateTime.utc(2026, 11, 30, 19, 59)),
        _transaction('1', 20000, DateTime.utc(2026, 11, 30, 20)),
        _transaction('2', 10000, now),
      ],
    );
    final remaining = TopUpValidation.monthlyRemaining(
      wallet: wallet,
      beneficiaryId: '1',
      now: now,
    );
    expect(remaining, (beneficiaryFils: 30000, totalFils: 270000));
  });
}

WalletEntityResponse _wallet({
  int balance = 10000,
  bool verified = false,
  List<TopUpTransactionEntityResponse> transactions = const [],
}) => WalletEntityResponse(
  balanceFils: balance,
  isVerified: verified,
  feeFils: 300,
  options: const [5000],
  transactions: transactions,
);

TopUpTransactionEntityResponse _transaction(
  String id,
  int amount,
  DateTime date,
) => TopUpTransactionEntityResponse(
  beneficiaryId: id,
  amountFils: amount,
  feeFils: 300,
  createdAt: date,
);

String? _validate(WalletEntityResponse wallet, DateTime now) =>
    TopUpValidation.validate(
      wallet: wallet,
      beneficiaryId: '1',
      amount: 5000,
      now: now,
    );
