import 'dart:convert';

import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/hive_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/conversion_history_model.dart';

abstract interface class ConversionHistoryLocalDataSource {
  Future<List<ConversionHistoryModel>> getHistory();

  Future<void> saveItem(ConversionHistoryModel item);

  Future<void> clearHistory();
}

@LazySingleton(as: ConversionHistoryLocalDataSource)
class ConversionHistoryLocalDataSourceImpl
    implements ConversionHistoryLocalDataSource {
  ConversionHistoryLocalDataSourceImpl(
    @Named('conversionHistoryBox') this._box,
  );

  final Box<String> _box;

  @override
  Future<List<ConversionHistoryModel>> getHistory() async {
    try {
      final raw = _box.get(HiveConstants.conversionHistoryListKey);
      if (raw == null) {
        return [];
      }

      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map(
            (item) => ConversionHistoryModel.fromJson(
              item as Map<String, dynamic>,
            ),
          )
          .toList(growable: false);
    } catch (_) {
      throw const CacheException();
    }
  }

  @override
  Future<void> saveItem(ConversionHistoryModel item) async {
    try {
      final current = await getHistory();
      final updated = [item, ...current];
      final trimmed = updated.take(AppConstants.maxHistoryItems).toList();

      await _box.put(
        HiveConstants.conversionHistoryListKey,
        jsonEncode(trimmed.map((model) => model.toJson()).toList()),
      );
    } catch (_) {
      throw const CacheException();
    }
  }

  @override
  Future<void> clearHistory() async {
    await _box.delete(HiveConstants.conversionHistoryListKey);
  }
}
