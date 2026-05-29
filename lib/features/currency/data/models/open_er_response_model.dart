import 'package:freezed_annotation/freezed_annotation.dart';

part 'open_er_response_model.freezed.dart';
part 'open_er_response_model.g.dart';

@freezed
abstract class OpenErResponseModel with _$OpenErResponseModel {
  const factory OpenErResponseModel({
    required String result,
    @JsonKey(name: 'base_code') required String baseCode,
    required Map<String, double> rates,
    @JsonKey(name: 'time_last_update_utc') String? timeLastUpdateUtc,
  }) = _OpenErResponseModel;

  factory OpenErResponseModel.fromJson(Map<String, dynamic> json) =>
      _$OpenErResponseModelFromJson(json);
}
