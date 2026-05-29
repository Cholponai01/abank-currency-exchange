// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'open_er_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OpenErResponseModel {

 String get result;@JsonKey(name: 'base_code') String get baseCode; Map<String, double> get rates;@JsonKey(name: 'time_last_update_utc') String? get timeLastUpdateUtc;
/// Create a copy of OpenErResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpenErResponseModelCopyWith<OpenErResponseModel> get copyWith => _$OpenErResponseModelCopyWithImpl<OpenErResponseModel>(this as OpenErResponseModel, _$identity);

  /// Serializes this OpenErResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenErResponseModel&&(identical(other.result, result) || other.result == result)&&(identical(other.baseCode, baseCode) || other.baseCode == baseCode)&&const DeepCollectionEquality().equals(other.rates, rates)&&(identical(other.timeLastUpdateUtc, timeLastUpdateUtc) || other.timeLastUpdateUtc == timeLastUpdateUtc));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,baseCode,const DeepCollectionEquality().hash(rates),timeLastUpdateUtc);

@override
String toString() {
  return 'OpenErResponseModel(result: $result, baseCode: $baseCode, rates: $rates, timeLastUpdateUtc: $timeLastUpdateUtc)';
}


}

/// @nodoc
abstract mixin class $OpenErResponseModelCopyWith<$Res>  {
  factory $OpenErResponseModelCopyWith(OpenErResponseModel value, $Res Function(OpenErResponseModel) _then) = _$OpenErResponseModelCopyWithImpl;
@useResult
$Res call({
 String result,@JsonKey(name: 'base_code') String baseCode, Map<String, double> rates,@JsonKey(name: 'time_last_update_utc') String? timeLastUpdateUtc
});




}
/// @nodoc
class _$OpenErResponseModelCopyWithImpl<$Res>
    implements $OpenErResponseModelCopyWith<$Res> {
  _$OpenErResponseModelCopyWithImpl(this._self, this._then);

  final OpenErResponseModel _self;
  final $Res Function(OpenErResponseModel) _then;

/// Create a copy of OpenErResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? result = null,Object? baseCode = null,Object? rates = null,Object? timeLastUpdateUtc = freezed,}) {
  return _then(_self.copyWith(
result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String,baseCode: null == baseCode ? _self.baseCode : baseCode // ignore: cast_nullable_to_non_nullable
as String,rates: null == rates ? _self.rates : rates // ignore: cast_nullable_to_non_nullable
as Map<String, double>,timeLastUpdateUtc: freezed == timeLastUpdateUtc ? _self.timeLastUpdateUtc : timeLastUpdateUtc // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OpenErResponseModel].
extension OpenErResponseModelPatterns on OpenErResponseModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpenErResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpenErResponseModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpenErResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _OpenErResponseModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpenErResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _OpenErResponseModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String result, @JsonKey(name: 'base_code')  String baseCode,  Map<String, double> rates, @JsonKey(name: 'time_last_update_utc')  String? timeLastUpdateUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpenErResponseModel() when $default != null:
return $default(_that.result,_that.baseCode,_that.rates,_that.timeLastUpdateUtc);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String result, @JsonKey(name: 'base_code')  String baseCode,  Map<String, double> rates, @JsonKey(name: 'time_last_update_utc')  String? timeLastUpdateUtc)  $default,) {final _that = this;
switch (_that) {
case _OpenErResponseModel():
return $default(_that.result,_that.baseCode,_that.rates,_that.timeLastUpdateUtc);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String result, @JsonKey(name: 'base_code')  String baseCode,  Map<String, double> rates, @JsonKey(name: 'time_last_update_utc')  String? timeLastUpdateUtc)?  $default,) {final _that = this;
switch (_that) {
case _OpenErResponseModel() when $default != null:
return $default(_that.result,_that.baseCode,_that.rates,_that.timeLastUpdateUtc);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OpenErResponseModel implements OpenErResponseModel {
  const _OpenErResponseModel({required this.result, @JsonKey(name: 'base_code') required this.baseCode, required final  Map<String, double> rates, @JsonKey(name: 'time_last_update_utc') this.timeLastUpdateUtc}): _rates = rates;
  factory _OpenErResponseModel.fromJson(Map<String, dynamic> json) => _$OpenErResponseModelFromJson(json);

@override final  String result;
@override@JsonKey(name: 'base_code') final  String baseCode;
 final  Map<String, double> _rates;
@override Map<String, double> get rates {
  if (_rates is EqualUnmodifiableMapView) return _rates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_rates);
}

@override@JsonKey(name: 'time_last_update_utc') final  String? timeLastUpdateUtc;

/// Create a copy of OpenErResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpenErResponseModelCopyWith<_OpenErResponseModel> get copyWith => __$OpenErResponseModelCopyWithImpl<_OpenErResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OpenErResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpenErResponseModel&&(identical(other.result, result) || other.result == result)&&(identical(other.baseCode, baseCode) || other.baseCode == baseCode)&&const DeepCollectionEquality().equals(other._rates, _rates)&&(identical(other.timeLastUpdateUtc, timeLastUpdateUtc) || other.timeLastUpdateUtc == timeLastUpdateUtc));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,result,baseCode,const DeepCollectionEquality().hash(_rates),timeLastUpdateUtc);

@override
String toString() {
  return 'OpenErResponseModel(result: $result, baseCode: $baseCode, rates: $rates, timeLastUpdateUtc: $timeLastUpdateUtc)';
}


}

/// @nodoc
abstract mixin class _$OpenErResponseModelCopyWith<$Res> implements $OpenErResponseModelCopyWith<$Res> {
  factory _$OpenErResponseModelCopyWith(_OpenErResponseModel value, $Res Function(_OpenErResponseModel) _then) = __$OpenErResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String result,@JsonKey(name: 'base_code') String baseCode, Map<String, double> rates,@JsonKey(name: 'time_last_update_utc') String? timeLastUpdateUtc
});




}
/// @nodoc
class __$OpenErResponseModelCopyWithImpl<$Res>
    implements _$OpenErResponseModelCopyWith<$Res> {
  __$OpenErResponseModelCopyWithImpl(this._self, this._then);

  final _OpenErResponseModel _self;
  final $Res Function(_OpenErResponseModel) _then;

/// Create a copy of OpenErResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? result = null,Object? baseCode = null,Object? rates = null,Object? timeLastUpdateUtc = freezed,}) {
  return _then(_OpenErResponseModel(
result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String,baseCode: null == baseCode ? _self.baseCode : baseCode // ignore: cast_nullable_to_non_nullable
as String,rates: null == rates ? _self._rates : rates // ignore: cast_nullable_to_non_nullable
as Map<String, double>,timeLastUpdateUtc: freezed == timeLastUpdateUtc ? _self.timeLastUpdateUtc : timeLastUpdateUtc // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
