// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversion_history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ConversionHistoryModel _$ConversionHistoryModelFromJson(
  Map<String, dynamic> json,
) => _ConversionHistoryModel(
  id: json['id'] as String,
  sourceCurrency: json['sourceCurrency'] as String,
  targetCurrency: json['targetCurrency'] as String,
  sourceAmount: (json['sourceAmount'] as num).toDouble(),
  targetAmount: (json['targetAmount'] as num).toDouble(),
  timestamp: json['timestamp'] as String,
);

Map<String, dynamic> _$ConversionHistoryModelToJson(
  _ConversionHistoryModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'sourceCurrency': instance.sourceCurrency,
  'targetCurrency': instance.targetCurrency,
  'sourceAmount': instance.sourceAmount,
  'targetAmount': instance.targetAmount,
  'timestamp': instance.timestamp,
};
