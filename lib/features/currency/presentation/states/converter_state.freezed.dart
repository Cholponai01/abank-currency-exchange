// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'converter_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConverterState {

 CurrencyCode get sourceCurrency; CurrencyCode get targetCurrency; String get amountInput; String get convertedAmount; bool get isConverting; String? get validationMessage; String? get errorMessage; ConversionResult? get lastResult;
/// Create a copy of ConverterState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConverterStateCopyWith<ConverterState> get copyWith => _$ConverterStateCopyWithImpl<ConverterState>(this as ConverterState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConverterState&&(identical(other.sourceCurrency, sourceCurrency) || other.sourceCurrency == sourceCurrency)&&(identical(other.targetCurrency, targetCurrency) || other.targetCurrency == targetCurrency)&&(identical(other.amountInput, amountInput) || other.amountInput == amountInput)&&(identical(other.convertedAmount, convertedAmount) || other.convertedAmount == convertedAmount)&&(identical(other.isConverting, isConverting) || other.isConverting == isConverting)&&(identical(other.validationMessage, validationMessage) || other.validationMessage == validationMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.lastResult, lastResult) || other.lastResult == lastResult));
}


@override
int get hashCode => Object.hash(runtimeType,sourceCurrency,targetCurrency,amountInput,convertedAmount,isConverting,validationMessage,errorMessage,lastResult);

@override
String toString() {
  return 'ConverterState(sourceCurrency: $sourceCurrency, targetCurrency: $targetCurrency, amountInput: $amountInput, convertedAmount: $convertedAmount, isConverting: $isConverting, validationMessage: $validationMessage, errorMessage: $errorMessage, lastResult: $lastResult)';
}


}

/// @nodoc
abstract mixin class $ConverterStateCopyWith<$Res>  {
  factory $ConverterStateCopyWith(ConverterState value, $Res Function(ConverterState) _then) = _$ConverterStateCopyWithImpl;
@useResult
$Res call({
 CurrencyCode sourceCurrency, CurrencyCode targetCurrency, String amountInput, String convertedAmount, bool isConverting, String? validationMessage, String? errorMessage, ConversionResult? lastResult
});




}
/// @nodoc
class _$ConverterStateCopyWithImpl<$Res>
    implements $ConverterStateCopyWith<$Res> {
  _$ConverterStateCopyWithImpl(this._self, this._then);

  final ConverterState _self;
  final $Res Function(ConverterState) _then;

/// Create a copy of ConverterState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sourceCurrency = null,Object? targetCurrency = null,Object? amountInput = null,Object? convertedAmount = null,Object? isConverting = null,Object? validationMessage = freezed,Object? errorMessage = freezed,Object? lastResult = freezed,}) {
  return _then(_self.copyWith(
sourceCurrency: null == sourceCurrency ? _self.sourceCurrency : sourceCurrency // ignore: cast_nullable_to_non_nullable
as CurrencyCode,targetCurrency: null == targetCurrency ? _self.targetCurrency : targetCurrency // ignore: cast_nullable_to_non_nullable
as CurrencyCode,amountInput: null == amountInput ? _self.amountInput : amountInput // ignore: cast_nullable_to_non_nullable
as String,convertedAmount: null == convertedAmount ? _self.convertedAmount : convertedAmount // ignore: cast_nullable_to_non_nullable
as String,isConverting: null == isConverting ? _self.isConverting : isConverting // ignore: cast_nullable_to_non_nullable
as bool,validationMessage: freezed == validationMessage ? _self.validationMessage : validationMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,lastResult: freezed == lastResult ? _self.lastResult : lastResult // ignore: cast_nullable_to_non_nullable
as ConversionResult?,
  ));
}

}


/// Adds pattern-matching-related methods to [ConverterState].
extension ConverterStatePatterns on ConverterState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConverterState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConverterState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConverterState value)  $default,){
final _that = this;
switch (_that) {
case _ConverterState():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConverterState value)?  $default,){
final _that = this;
switch (_that) {
case _ConverterState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CurrencyCode sourceCurrency,  CurrencyCode targetCurrency,  String amountInput,  String convertedAmount,  bool isConverting,  String? validationMessage,  String? errorMessage,  ConversionResult? lastResult)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConverterState() when $default != null:
return $default(_that.sourceCurrency,_that.targetCurrency,_that.amountInput,_that.convertedAmount,_that.isConverting,_that.validationMessage,_that.errorMessage,_that.lastResult);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CurrencyCode sourceCurrency,  CurrencyCode targetCurrency,  String amountInput,  String convertedAmount,  bool isConverting,  String? validationMessage,  String? errorMessage,  ConversionResult? lastResult)  $default,) {final _that = this;
switch (_that) {
case _ConverterState():
return $default(_that.sourceCurrency,_that.targetCurrency,_that.amountInput,_that.convertedAmount,_that.isConverting,_that.validationMessage,_that.errorMessage,_that.lastResult);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CurrencyCode sourceCurrency,  CurrencyCode targetCurrency,  String amountInput,  String convertedAmount,  bool isConverting,  String? validationMessage,  String? errorMessage,  ConversionResult? lastResult)?  $default,) {final _that = this;
switch (_that) {
case _ConverterState() when $default != null:
return $default(_that.sourceCurrency,_that.targetCurrency,_that.amountInput,_that.convertedAmount,_that.isConverting,_that.validationMessage,_that.errorMessage,_that.lastResult);case _:
  return null;

}
}

}

/// @nodoc


class _ConverterState implements ConverterState {
  const _ConverterState({this.sourceCurrency = CurrencyCode.usd, this.targetCurrency = CurrencyCode.eur, this.amountInput = '', this.convertedAmount = '', this.isConverting = false, this.validationMessage, this.errorMessage, this.lastResult});
  

@override@JsonKey() final  CurrencyCode sourceCurrency;
@override@JsonKey() final  CurrencyCode targetCurrency;
@override@JsonKey() final  String amountInput;
@override@JsonKey() final  String convertedAmount;
@override@JsonKey() final  bool isConverting;
@override final  String? validationMessage;
@override final  String? errorMessage;
@override final  ConversionResult? lastResult;

/// Create a copy of ConverterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConverterStateCopyWith<_ConverterState> get copyWith => __$ConverterStateCopyWithImpl<_ConverterState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConverterState&&(identical(other.sourceCurrency, sourceCurrency) || other.sourceCurrency == sourceCurrency)&&(identical(other.targetCurrency, targetCurrency) || other.targetCurrency == targetCurrency)&&(identical(other.amountInput, amountInput) || other.amountInput == amountInput)&&(identical(other.convertedAmount, convertedAmount) || other.convertedAmount == convertedAmount)&&(identical(other.isConverting, isConverting) || other.isConverting == isConverting)&&(identical(other.validationMessage, validationMessage) || other.validationMessage == validationMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.lastResult, lastResult) || other.lastResult == lastResult));
}


@override
int get hashCode => Object.hash(runtimeType,sourceCurrency,targetCurrency,amountInput,convertedAmount,isConverting,validationMessage,errorMessage,lastResult);

@override
String toString() {
  return 'ConverterState(sourceCurrency: $sourceCurrency, targetCurrency: $targetCurrency, amountInput: $amountInput, convertedAmount: $convertedAmount, isConverting: $isConverting, validationMessage: $validationMessage, errorMessage: $errorMessage, lastResult: $lastResult)';
}


}

/// @nodoc
abstract mixin class _$ConverterStateCopyWith<$Res> implements $ConverterStateCopyWith<$Res> {
  factory _$ConverterStateCopyWith(_ConverterState value, $Res Function(_ConverterState) _then) = __$ConverterStateCopyWithImpl;
@override @useResult
$Res call({
 CurrencyCode sourceCurrency, CurrencyCode targetCurrency, String amountInput, String convertedAmount, bool isConverting, String? validationMessage, String? errorMessage, ConversionResult? lastResult
});




}
/// @nodoc
class __$ConverterStateCopyWithImpl<$Res>
    implements _$ConverterStateCopyWith<$Res> {
  __$ConverterStateCopyWithImpl(this._self, this._then);

  final _ConverterState _self;
  final $Res Function(_ConverterState) _then;

/// Create a copy of ConverterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sourceCurrency = null,Object? targetCurrency = null,Object? amountInput = null,Object? convertedAmount = null,Object? isConverting = null,Object? validationMessage = freezed,Object? errorMessage = freezed,Object? lastResult = freezed,}) {
  return _then(_ConverterState(
sourceCurrency: null == sourceCurrency ? _self.sourceCurrency : sourceCurrency // ignore: cast_nullable_to_non_nullable
as CurrencyCode,targetCurrency: null == targetCurrency ? _self.targetCurrency : targetCurrency // ignore: cast_nullable_to_non_nullable
as CurrencyCode,amountInput: null == amountInput ? _self.amountInput : amountInput // ignore: cast_nullable_to_non_nullable
as String,convertedAmount: null == convertedAmount ? _self.convertedAmount : convertedAmount // ignore: cast_nullable_to_non_nullable
as String,isConverting: null == isConverting ? _self.isConverting : isConverting // ignore: cast_nullable_to_non_nullable
as bool,validationMessage: freezed == validationMessage ? _self.validationMessage : validationMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,lastResult: freezed == lastResult ? _self.lastResult : lastResult // ignore: cast_nullable_to_non_nullable
as ConversionResult?,
  ));
}


}

// dart format on
