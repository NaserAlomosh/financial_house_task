import 'package:financial_house_task/data/di/injection.dart';
import 'package:financial_house_task/domain/base/api_result/api_result.dart';
import 'package:financial_house_task/domain/base/error/app_error.dart';
import 'package:financial_house_task/domain/base/entity/base_response_entity.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/beneficiary_entity_response.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/top_up_transaction_entity_response.dart';
import 'package:financial_house_task/domain/entity/remote/response/top_up/wallet_entity_response.dart';
import 'package:financial_house_task/domain/repository/remote/top_up/top_up_repository.dart';
import 'package:financial_house_task/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';

void main() {
  testWidgets('The wallet shows its balance and active beneficiaries', (
    tester,
  ) async {
    final repository = _WalletFixture();
    await configureDependencies();
    await GetIt.I.unregister<TopUpRepository>();
    GetIt.I.registerSingleton<TopUpRepository>(repository);
    addTearDown(GetIt.I.reset);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Mobile top-up'), findsOneWidget);
    expect(find.text('AED 25.00'), findsOneWidget);
    expect(find.text('Personal'), findsOneWidget);
    final initialReads = repository.beneficiaryReads;

    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, 'Duplicate');
    await tester.enterText(find.byType(TextFormField).last, '0500000001');
    await tester.ensureVisible(
      find.widgetWithText(FilledButton, 'Add beneficiary'),
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Add beneficiary'));
    await tester.pumpAndSettle();
    expect(
      find.text('This mobile number is already a beneficiary.'),
      findsWidgets,
    );

    expect(repository.beneficiaryReads, initialReads);

    await tester.tap(find.byTooltip('Close sheet'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Edit Personal'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Family');
    await tester.ensureVisible(find.text('Save nickname'));
    await tester.tap(find.text('Save nickname'));
    await tester.pumpAndSettle();
    expect(repository.editedId, '1');
    expect(find.text('Family'), findsOneWidget);

    await tester.tap(find.text('Family'));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'AED 30.00'))
          .onSelected,
      isNull,
    );
    expect(find.text('This beneficiary remaining: AED 500.00'), findsOneWidget);
    await tester.tap(find.text('AED 5.00'));
    await tester.pumpAndSettle();

    expect(find.text('Total  AED 8.00'), findsOneWidget);
    final amountField = tester.widget<TextField>(find.byType(TextField));
    expect(amountField.readOnly, isTrue);
    expect(amountField.controller?.text, 'AED 5.00');

    await tester.tap(find.byTooltip('Close sheet'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Delete Family'));
    await tester.pumpAndSettle();
    expect(repository.deletedId, isNull);

    await tester.tap(find.text('Delete beneficiary').last);
    await tester.pumpAndSettle();
    expect(find.text('Could not delete beneficiary.'), findsWidgets);
    expect(find.text('Delete beneficiary'), findsWidgets);

    repository.failDeletion = false;
    await tester.tap(find.text('Delete beneficiary').last);
    await tester.pumpAndSettle();
    expect(repository.deletedId, '1');
    expect(find.text('Family'), findsNothing);
  });
}

class _WalletFixture implements TopUpRepository {
  bool failDeletion = true;
  int beneficiaryReads = 0;
  String? deletedId;
  String? editedId;

  @override
  Future<ApiResult<BaseResponseEntity<WalletEntityResponse>>>
  getWallet() async => const ApiResult.success(
    BaseResponseEntity(
      content: WalletEntityResponse(
        balanceFils: 2500,
        isVerified: false,
        feeFils: 300,
        options: [500, 3000],
        transactions: [],
      ),
    ),
  );

  @override
  Future<ApiResult<BaseResponseEntity<List<BeneficiaryEntityResponse>>>>
  getBeneficiaries() async {
    beneficiaryReads++;
    return const ApiResult.success(
      BaseResponseEntity(
        content: [
          BeneficiaryEntityResponse(
            id: '1',
            nickname: 'Personal',
            phoneNumber: '+971500000001',
          ),
        ],
      ),
    );
  }

  @override
  Future<ApiResult<BaseResponseEntity<BeneficiaryEntityResponse>>>
  addBeneficiary(String nickname, String phoneNumber) =>
      throw UnimplementedError();

  @override
  Future<ApiResult<BaseResponseEntity<BeneficiaryEntityResponse>>>
  editBeneficiary(String beneficiaryId, String nickname) async {
    editedId = beneficiaryId;
    return ApiResult.success(
      BaseResponseEntity(
        content: BeneficiaryEntityResponse(
          id: beneficiaryId,
          nickname: nickname,
          phoneNumber: '+971500000001',
        ),
      ),
    );
  }

  @override
  Future<ApiResult<BaseResponseEntity<void>>> deleteBeneficiary(
    String beneficiaryId,
  ) async {
    if (failDeletion) {
      return const ApiResult.failure(
        AppError(message: 'Could not delete beneficiary.'),
      );
    }

    deletedId = beneficiaryId;
    return const ApiResult.success(BaseResponseEntity<void>(content: null));
  }

  @override
  Future<ApiResult<BaseResponseEntity<WalletEntityResponse>>> submitTopUp(
    WalletEntityResponse wallet,
    TopUpTransactionEntityResponse transaction,
  ) => throw UnimplementedError();
}
