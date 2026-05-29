import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/currency_code.dart';
import '../models/frankfurter_response_model.dart';
import '../models/open_er_response_model.dart';

abstract interface class ExchangeRateRemoteDataSource {
  Future<FrankfurterResponseModel> fetchFromFrankfurter({
    required CurrencyCode baseCurrency,
  });

  Future<OpenErResponseModel> fetchFromOpenEr({
    required CurrencyCode baseCurrency,
  });
}

@LazySingleton(as: ExchangeRateRemoteDataSource)
class ExchangeRateRemoteDataSourceImpl implements ExchangeRateRemoteDataSource {
  ExchangeRateRemoteDataSourceImpl(@Named('frankfurter') this._frankfurterDio);

  final Dio _frankfurterDio;

  static const _supportedSymbols = CurrencyCode.supportedApiCodes;

  @override
  Future<FrankfurterResponseModel> fetchFromFrankfurter({
    required CurrencyCode baseCurrency,
  }) async {
    final symbols = _supportedSymbols
        .where((code) => code != baseCurrency.code)
        .join(',');

    final response = await _frankfurterDio.get<Map<String, dynamic>>(
      '/latest',
      queryParameters: {
        'from': baseCurrency.code,
        if (symbols.isNotEmpty) 'to': symbols,
      },
    );

    return _parseFrankfurter(response);
  }

  @override
  Future<OpenErResponseModel> fetchFromOpenEr({
    required CurrencyCode baseCurrency,
  }) async {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.openErApiBaseUrl,
        connectTimeout: ApiConstants.connectTimeout,
        receiveTimeout: ApiConstants.receiveTimeout,
      ),
    );

    final response = await dio.get<Map<String, dynamic>>(
      '/latest/${baseCurrency.code}',
    );

    final data = response.data;
    if (data == null) {
      throw const ParseException();
    }

    final model = OpenErResponseModel.fromJson(data);
    if (model.result != 'success') {
      throw const ParseException();
    }

    return model;
  }

  FrankfurterResponseModel _parseFrankfurter(
    Response<Map<String, dynamic>> response,
  ) {
    final data = response.data;
    if (data == null || response.statusCode != 200) {
      throw const ParseException();
    }
    return FrankfurterResponseModel.fromJson(data);
  }
}
