// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'open_er_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OpenErResponseModel _$OpenErResponseModelFromJson(Map<String, dynamic> json) =>
    _OpenErResponseModel(
      result: json['result'] as String,
      baseCode: json['base_code'] as String,
      rates: (json['rates'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
      timeLastUpdateUtc: json['time_last_update_utc'] as String?,
    );

Map<String, dynamic> _$OpenErResponseModelToJson(
  _OpenErResponseModel instance,
) => <String, dynamic>{
  'result': instance.result,
  'base_code': instance.baseCode,
  'rates': instance.rates,
  'time_last_update_utc': instance.timeLastUpdateUtc,
};
