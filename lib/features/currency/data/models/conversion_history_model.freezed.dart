// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'conversion_history_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConversionHistoryModel {

 String get id; String get sourceCurrency; String get targetCurrency; double get sourceAmount; double get targetAmount; String get timestamp;
/// Create a copy of ConversionHistoryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConversionHistoryModelCopyWith<ConversionHistoryModel> get copyWith => _$ConversionHistoryModelCopyWithImpl<ConversionHistoryModel>(this as ConversionHistoryModel, _$identity);

  /// Serializes this ConversionHistoryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConversionHistoryModel&&(identical(other.id, id) || other.id == id)&&(identical(other.sourceCurrency, sourceCurrency) || other.sourceCurrency == sourceCurrency)&&(identical(other.targetCurrency, targetCurrency) || other.targetCurrency == targetCurrency)&&(identical(other.sourceAmount, sourceAmount) || other.sourceAmount == sourceAmount)&&(identical(other.targetAmount, targetAmount) || other.targetAmount == targetAmount)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,sourceCurrency,targetCurrency,sourceAmount,targetAmount,timestamp);

@override
String toString() {
  return 'ConversionHistoryModel(id: $id, sourceCurrency: $sourceCurrency, targetCurrency: $targetCurrency, sourceAmount: $sourceAmount, targetAmount: $targetAmount, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class $ConversionHistoryModelCopyWith<$Res>  {
  factory $ConversionHistoryModelCopyWith(ConversionHistoryModel value, $Res Function(ConversionHistoryModel) _then) = _$ConversionHistoryModelCopyWithImpl;
@useResult
$Res call({
 String id, String sourceCurrency, String targetCurrency, double sourceAmount, double targetAmount, String timestamp
});




}
/// @nodoc
class _$ConversionHistoryModelCopyWithImpl<$Res>
    implements $ConversionHistoryModelCopyWith<$Res> {
  _$ConversionHistoryModelCopyWithImpl(this._self, this._then);

  final ConversionHistoryModel _self;
  final $Res Function(ConversionHistoryModel) _then;

/// Create a copy of ConversionHistoryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? sourceCurrency = null,Object? targetCurrency = null,Object? sourceAmount = null,Object? targetAmount = null,Object? timestamp = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sourceCurrency: null == sourceCurrency ? _self.sourceCurrency : sourceCurrency // ignore: cast_nullable_to_non_nullable
as String,targetCurrency: null == targetCurrency ? _self.targetCurrency : targetCurrency // ignore: cast_nullable_to_non_nullable
as String,sourceAmount: null == sourceAmount ? _self.sourceAmount : sourceAmount // ignore: cast_nullable_to_non_nullable
as double,targetAmount: null == targetAmount ? _self.targetAmount : targetAmount // ignore: cast_nullable_to_non_nullable
as double,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ConversionHistoryModel].
extension ConversionHistoryModelPatterns on ConversionHistoryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConversionHistoryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConversionHistoryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConversionHistoryModel value)  $default,){
final _that = this;
switch (_that) {
case _ConversionHistoryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConversionHistoryModel value)?  $default,){
final _that = this;
switch (_that) {
case _ConversionHistoryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String sourceCurrency,  String targetCurrency,  double sourceAmount,  double targetAmount,  String timestamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConversionHistoryModel() when $default != null:
return $default(_that.id,_that.sourceCurrency,_that.targetCurrency,_that.sourceAmount,_that.targetAmount,_that.timestamp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String sourceCurrency,  String targetCurrency,  double sourceAmount,  double targetAmount,  String timestamp)  $default,) {final _that = this;
switch (_that) {
case _ConversionHistoryModel():
return $default(_that.id,_that.sourceCurrency,_that.targetCurrency,_that.sourceAmount,_that.targetAmount,_that.timestamp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String sourceCurrency,  String targetCurrency,  double sourceAmount,  double targetAmount,  String timestamp)?  $default,) {final _that = this;
switch (_that) {
case _ConversionHistoryModel() when $default != null:
return $default(_that.id,_that.sourceCurrency,_that.targetCurrency,_that.sourceAmount,_that.targetAmount,_that.timestamp);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConversionHistoryModel implements ConversionHistoryModel {
  const _ConversionHistoryModel({required this.id, required this.sourceCurrency, required this.targetCurrency, required this.sourceAmount, required this.targetAmount, required this.timestamp});
  factory _ConversionHistoryModel.fromJson(Map<String, dynamic> json) => _$ConversionHistoryModelFromJson(json);

@override final  String id;
@override final  String sourceCurrency;
@override final  String targetCurrency;
@override final  double sourceAmount;
@override final  double targetAmount;
@override final  String timestamp;

/// Create a copy of ConversionHistoryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConversionHistoryModelCopyWith<_ConversionHistoryModel> get copyWith => __$ConversionHistoryModelCopyWithImpl<_ConversionHistoryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConversionHistoryModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConversionHistoryModel&&(identical(other.id, id) || other.id == id)&&(identical(other.sourceCurrency, sourceCurrency) || other.sourceCurrency == sourceCurrency)&&(identical(other.targetCurrency, targetCurrency) || other.targetCurrency == targetCurrency)&&(identical(other.sourceAmount, sourceAmount) || other.sourceAmount == sourceAmount)&&(identical(other.targetAmount, targetAmount) || other.targetAmount == targetAmount)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,sourceCurrency,targetCurrency,sourceAmount,targetAmount,timestamp);

@override
String toString() {
  return 'ConversionHistoryModel(id: $id, sourceCurrency: $sourceCurrency, targetCurrency: $targetCurrency, sourceAmount: $sourceAmount, targetAmount: $targetAmount, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class _$ConversionHistoryModelCopyWith<$Res> implements $ConversionHistoryModelCopyWith<$Res> {
  factory _$ConversionHistoryModelCopyWith(_ConversionHistoryModel value, $Res Function(_ConversionHistoryModel) _then) = __$ConversionHistoryModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String sourceCurrency, String targetCurrency, double sourceAmount, double targetAmount, String timestamp
});




}
/// @nodoc
class __$ConversionHistoryModelCopyWithImpl<$Res>
    implements _$ConversionHistoryModelCopyWith<$Res> {
  __$ConversionHistoryModelCopyWithImpl(this._self, this._then);

  final _ConversionHistoryModel _self;
  final $Res Function(_ConversionHistoryModel) _then;

/// Create a copy of ConversionHistoryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? sourceCurrency = null,Object? targetCurrency = null,Object? sourceAmount = null,Object? targetAmount = null,Object? timestamp = null,}) {
  return _then(_ConversionHistoryModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sourceCurrency: null == sourceCurrency ? _self.sourceCurrency : sourceCurrency // ignore: cast_nullable_to_non_nullable
as String,targetCurrency: null == targetCurrency ? _self.targetCurrency : targetCurrency // ignore: cast_nullable_to_non_nullable
as String,sourceAmount: null == sourceAmount ? _self.sourceAmount : sourceAmount // ignore: cast_nullable_to_non_nullable
as double,targetAmount: null == targetAmount ? _self.targetAmount : targetAmount // ignore: cast_nullable_to_non_nullable
as double,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
