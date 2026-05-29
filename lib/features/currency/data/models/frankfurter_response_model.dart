import 'package:freezed_annotation/freezed_annotation.dart';

part 'frankfurter_response_model.freezed.dart';
part 'frankfurter_response_model.g.dart';

@freezed
abstract class FrankfurterResponseModel with _$FrankfurterResponseModel {
  const factory FrankfurterResponseModel({
    required double amount,
    required String base,
    required String date,
    required Map<String, double> rates,
  }) = _FrankfurterResponseModel;

  factory FrankfurterResponseModel.fromJson(Map<String, dynamic> json) =>
      _$FrankfurterResponseModelFromJson(json);
}
