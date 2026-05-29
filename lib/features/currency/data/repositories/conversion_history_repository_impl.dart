import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/error_mapper.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/utils/typedefs.dart';
import '../../domain/entities/conversion_history_item.dart';
import '../../domain/entities/conversion_result.dart';
import '../../domain/repositories/conversion_history_repository.dart';
import '../datasources/conversion_history_local_datasource.dart';
import '../mappers/conversion_history_mapper.dart';

@LazySingleton(as: ConversionHistoryRepository)
class ConversionHistoryRepositoryImpl implements ConversionHistoryRepository {
  ConversionHistoryRepositoryImpl(this._localDataSource);

  final ConversionHistoryLocalDataSource _localDataSource;

  @override
  ResultFuture<List<ConversionHistoryItem>> getHistory() async {
    try {
      final models = await _localDataSource.getHistory();
      final items = models.map(ConversionHistoryMapper.toEntity).toList();
      return Right(items);
    } on AppException catch (error) {
      return Left(ErrorMapper.mapException(error));
    }
  }

  @override
  ResultFuture<void> saveConversion(ConversionResult result) async {
    try {
      final model = ConversionHistoryMapper.fromResult(result);
      await _localDataSource.saveItem(model);
      return const Right(null);
    } on AppException catch (error) {
      return Left(ErrorMapper.mapException(error));
    }
  }

  @override
  ResultFuture<void> clearHistory() async {
    try {
      await _localDataSource.clearHistory();
      return const Right(null);
    } on AppException catch (error) {
      return Left(ErrorMapper.mapException(error));
    }
  }
}
