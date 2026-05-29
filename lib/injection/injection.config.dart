// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:connectivity_plus/connectivity_plus.dart' as _i895;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:hive/hive.dart' as _i979;
import 'package:injectable/injectable.dart' as _i526;

import '../core/network/dio_client.dart' as _i393;
import '../core/utils/connectivity_service.dart' as _i522;
import '../features/currency/data/datasources/conversion_history_local_datasource.dart'
    as _i20;
import '../features/currency/data/datasources/exchange_rate_remote_datasource.dart'
    as _i864;
import '../features/currency/data/repositories/conversion_history_repository_impl.dart'
    as _i342;
import '../features/currency/data/repositories/exchange_rate_repository_impl.dart'
    as _i175;
import '../features/currency/domain/repositories/conversion_history_repository.dart'
    as _i462;
import '../features/currency/domain/repositories/exchange_rate_repository.dart'
    as _i432;
import '../features/currency/domain/usecases/clear_conversion_history_usecase.dart'
    as _i364;
import '../features/currency/domain/usecases/convert_currency_usecase.dart'
    as _i190;
import '../features/currency/domain/usecases/get_conversion_history_usecase.dart'
    as _i297;
import '../features/currency/domain/usecases/get_exchange_rates_usecase.dart'
    as _i503;
import '../features/currency/domain/usecases/save_conversion_history_usecase.dart'
    as _i345;
import '../features/currency/presentation/cubit/converter_cubit.dart' as _i9;
import '../features/currency/presentation/cubit/exchange_rates_cubit.dart'
    as _i3;
import '../features/currency/presentation/cubit/history_cubit.dart' as _i856;
import 'connectivity_module.dart' as _i262;
import 'frankfurter_module.dart' as _i493;
import 'hive_module.dart' as _i576;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final connectivityModule = _$ConnectivityModule();
    final hiveModule = _$HiveModule();
    final frankfurterModule = _$FrankfurterModule();
    final networkModule = _$NetworkModule();
    gh.lazySingleton<_i393.DioClient>(() => _i393.DioClient());
    gh.lazySingleton<_i895.Connectivity>(
      () => connectivityModule.connectivity(),
    );
    await gh.factoryAsync<_i979.Box<String>>(
      () => hiveModule.conversionHistoryBox(),
      instanceName: 'conversionHistoryBox',
      preResolve: true,
    );
    gh.lazySingleton<_i361.Dio>(
      () => frankfurterModule.frankfurterDio(),
      instanceName: 'frankfurter',
    );
    gh.lazySingleton<_i20.ConversionHistoryLocalDataSource>(
      () => _i20.ConversionHistoryLocalDataSourceImpl(
        gh<_i979.Box<String>>(instanceName: 'conversionHistoryBox'),
      ),
    );
    gh.lazySingleton<_i522.ConnectivityService>(
      () => _i522.ConnectivityService(gh<_i895.Connectivity>()),
    );
    gh.lazySingleton<_i361.Dio>(() => networkModule.dio(gh<_i393.DioClient>()));
    gh.lazySingleton<_i462.ConversionHistoryRepository>(
      () => _i342.ConversionHistoryRepositoryImpl(
        gh<_i20.ConversionHistoryLocalDataSource>(),
      ),
    );
    gh.factory<_i364.ClearConversionHistoryUseCase>(
      () => _i364.ClearConversionHistoryUseCase(
        gh<_i462.ConversionHistoryRepository>(),
      ),
    );
    gh.factory<_i297.GetConversionHistoryUseCase>(
      () => _i297.GetConversionHistoryUseCase(
        gh<_i462.ConversionHistoryRepository>(),
      ),
    );
    gh.factory<_i345.SaveConversionHistoryUseCase>(
      () => _i345.SaveConversionHistoryUseCase(
        gh<_i462.ConversionHistoryRepository>(),
      ),
    );
    gh.lazySingleton<_i856.HistoryCubit>(
      () => _i856.HistoryCubit(
        gh<_i297.GetConversionHistoryUseCase>(),
        gh<_i364.ClearConversionHistoryUseCase>(),
      ),
    );
    gh.lazySingleton<_i864.ExchangeRateRemoteDataSource>(
      () => _i864.ExchangeRateRemoteDataSourceImpl(
        gh<_i361.Dio>(instanceName: 'frankfurter'),
      ),
    );
    gh.lazySingleton<_i432.ExchangeRateRepository>(
      () => _i175.ExchangeRateRepositoryImpl(
        gh<_i864.ExchangeRateRemoteDataSource>(),
        gh<_i522.ConnectivityService>(),
      ),
    );
    gh.factory<_i190.ConvertCurrencyUseCase>(
      () => _i190.ConvertCurrencyUseCase(gh<_i432.ExchangeRateRepository>()),
    );
    gh.factory<_i503.GetExchangeRatesUseCase>(
      () => _i503.GetExchangeRatesUseCase(gh<_i432.ExchangeRateRepository>()),
    );
    gh.lazySingleton<_i3.ExchangeRatesCubit>(
      () => _i3.ExchangeRatesCubit(gh<_i503.GetExchangeRatesUseCase>()),
    );
    gh.lazySingleton<_i9.ConverterCubit>(
      () => _i9.ConverterCubit(
        gh<_i190.ConvertCurrencyUseCase>(),
        gh<_i345.SaveConversionHistoryUseCase>(),
        gh<_i856.HistoryCubit>(),
      ),
    );
    return this;
  }
}

class _$ConnectivityModule extends _i262.ConnectivityModule {}

class _$HiveModule extends _i576.HiveModule {}

class _$FrankfurterModule extends _i493.FrankfurterModule {}

class _$NetworkModule extends _i393.NetworkModule {}
