// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:financial_house_task/data/di/remote_module.dart' as _i47;
import 'package:financial_house_task/data/repository/mock_top_up_repository.dart'
    as _i775;
import 'package:financial_house_task/data/service/remote/api_service.dart'
    as _i124;
import 'package:financial_house_task/domain/repository/remote/top_up/top_up_repository.dart'
    as _i321;
import 'package:financial_house_task/domain/usecase/remote/top_up/add_beneficiary_usecase.dart'
    as _i74;
import 'package:financial_house_task/domain/usecase/remote/top_up/delete_beneficiary_usecase.dart'
    as _i817;
import 'package:financial_house_task/domain/usecase/remote/top_up/edit_beneficiary_usecase.dart'
    as _i957;
import 'package:financial_house_task/domain/usecase/remote/top_up/get_beneficiaries_usecase.dart'
    as _i119;
import 'package:financial_house_task/domain/usecase/remote/top_up/get_wallet_usecase.dart'
    as _i534;
import 'package:financial_house_task/domain/usecase/remote/top_up/submit_top_up_usecase.dart'
    as _i466;
import 'package:financial_house_task/presentation/features/top_up/add_beneficiary/cubit/add_beneficiary_sheet_cubit.dart'
    as _i181;
import 'package:financial_house_task/presentation/features/top_up/delete_beneficiary/cubit/delete_beneficiary_sheet_cubit.dart'
    as _i299;
import 'package:financial_house_task/presentation/features/top_up/edit_beneficiary/cubit/edit_beneficiary_sheet_cubit.dart'
    as _i828;
import 'package:financial_house_task/presentation/features/top_up/submit_top_up/cubit/submit_top_up_sheet_cubit.dart'
    as _i264;
import 'package:financial_house_task/presentation/features/top_up/top_up_overview/cubit/top_up_cubit.dart'
    as _i279;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final remoteModule = _$RemoteModule();
    gh.lazySingleton<_i361.Dio>(() => remoteModule.dio());
    gh.factory<String>(
      () => remoteModule.mockUserId,
      instanceName: 'mockUserId',
    );
    gh.lazySingleton<_i124.ApiService>(
      () => remoteModule.apiService(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i321.TopUpRepository>(
      () => _i775.MockTopUpRepository(
        gh<_i124.ApiService>(),
        userId: gh<String>(instanceName: 'mockUserId'),
      ),
    );
    gh.lazySingleton<_i74.AddBeneficiaryUsecase>(
      () => _i74.AddBeneficiaryUsecase(gh<_i321.TopUpRepository>()),
    );
    gh.lazySingleton<_i817.DeleteBeneficiaryUsecase>(
      () => _i817.DeleteBeneficiaryUsecase(gh<_i321.TopUpRepository>()),
    );
    gh.lazySingleton<_i957.EditBeneficiaryUsecase>(
      () => _i957.EditBeneficiaryUsecase(gh<_i321.TopUpRepository>()),
    );
    gh.lazySingleton<_i119.GetBeneficiariesUsecase>(
      () => _i119.GetBeneficiariesUsecase(gh<_i321.TopUpRepository>()),
    );
    gh.lazySingleton<_i534.GetWalletUsecase>(
      () => _i534.GetWalletUsecase(gh<_i321.TopUpRepository>()),
    );
    gh.lazySingleton<_i466.SubmitTopUpUsecase>(
      () => _i466.SubmitTopUpUsecase(gh<_i321.TopUpRepository>()),
    );
    gh.factory<_i828.EditBeneficiarySheetCubit>(
      () => _i828.EditBeneficiarySheetCubit(gh<_i957.EditBeneficiaryUsecase>()),
    );
    gh.factory<_i264.SubmitTopUpSheetCubit>(
      () => _i264.SubmitTopUpSheetCubit(
        gh<_i534.GetWalletUsecase>(),
        gh<_i119.GetBeneficiariesUsecase>(),
        gh<_i466.SubmitTopUpUsecase>(),
      ),
    );
    gh.factory<_i299.DeleteBeneficiarySheetCubit>(
      () => _i299.DeleteBeneficiarySheetCubit(
        gh<_i817.DeleteBeneficiaryUsecase>(),
      ),
    );
    gh.factory<_i181.AddBeneficiarySheetCubit>(
      () => _i181.AddBeneficiarySheetCubit(gh<_i74.AddBeneficiaryUsecase>()),
    );
    gh.factory<_i279.TopUpCubit>(
      () => _i279.TopUpCubit(
        gh<_i534.GetWalletUsecase>(),
        gh<_i119.GetBeneficiariesUsecase>(),
      ),
    );
    return this;
  }
}

class _$RemoteModule extends _i47.RemoteModule {}
