// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exchange_rates_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExchangeRatesState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExchangeRatesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExchangeRatesState()';
}


}

/// @nodoc
class $ExchangeRatesStateCopyWith<$Res>  {
$ExchangeRatesStateCopyWith(ExchangeRatesState _, $Res Function(ExchangeRatesState) __);
}


/// Adds pattern-matching-related methods to [ExchangeRatesState].
extension ExchangeRatesStatePatterns on ExchangeRatesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ExchangeRatesInitial value)?  initial,TResult Function( ExchangeRatesLoading value)?  loading,TResult Function( ExchangeRatesSuccess value)?  success,TResult Function( ExchangeRatesError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ExchangeRatesInitial() when initial != null:
return initial(_that);case ExchangeRatesLoading() when loading != null:
return loading(_that);case ExchangeRatesSuccess() when success != null:
return success(_that);case ExchangeRatesError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ExchangeRatesInitial value)  initial,required TResult Function( ExchangeRatesLoading value)  loading,required TResult Function( ExchangeRatesSuccess value)  success,required TResult Function( ExchangeRatesError value)  error,}){
final _that = this;
switch (_that) {
case ExchangeRatesInitial():
return initial(_that);case ExchangeRatesLoading():
return loading(_that);case ExchangeRatesSuccess():
return success(_that);case ExchangeRatesError():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ExchangeRatesInitial value)?  initial,TResult? Function( ExchangeRatesLoading value)?  loading,TResult? Function( ExchangeRatesSuccess value)?  success,TResult? Function( ExchangeRatesError value)?  error,}){
final _that = this;
switch (_that) {
case ExchangeRatesInitial() when initial != null:
return initial(_that);case ExchangeRatesLoading() when loading != null:
return loading(_that);case ExchangeRatesSuccess() when success != null:
return success(_that);case ExchangeRatesError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( CurrencyCode? baseCurrency)?  loading,TResult Function( CurrencyCode baseCurrency,  ExchangeRateSnapshot? snapshot,  bool isListLoading,  bool isRefreshing,  String? listError)?  success,TResult Function( String message,  CurrencyCode? baseCurrency)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ExchangeRatesInitial() when initial != null:
return initial();case ExchangeRatesLoading() when loading != null:
return loading(_that.baseCurrency);case ExchangeRatesSuccess() when success != null:
return success(_that.baseCurrency,_that.snapshot,_that.isListLoading,_that.isRefreshing,_that.listError);case ExchangeRatesError() when error != null:
return error(_that.message,_that.baseCurrency);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( CurrencyCode? baseCurrency)  loading,required TResult Function( CurrencyCode baseCurrency,  ExchangeRateSnapshot? snapshot,  bool isListLoading,  bool isRefreshing,  String? listError)  success,required TResult Function( String message,  CurrencyCode? baseCurrency)  error,}) {final _that = this;
switch (_that) {
case ExchangeRatesInitial():
return initial();case ExchangeRatesLoading():
return loading(_that.baseCurrency);case ExchangeRatesSuccess():
return success(_that.baseCurrency,_that.snapshot,_that.isListLoading,_that.isRefreshing,_that.listError);case ExchangeRatesError():
return error(_that.message,_that.baseCurrency);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( CurrencyCode? baseCurrency)?  loading,TResult? Function( CurrencyCode baseCurrency,  ExchangeRateSnapshot? snapshot,  bool isListLoading,  bool isRefreshing,  String? listError)?  success,TResult? Function( String message,  CurrencyCode? baseCurrency)?  error,}) {final _that = this;
switch (_that) {
case ExchangeRatesInitial() when initial != null:
return initial();case ExchangeRatesLoading() when loading != null:
return loading(_that.baseCurrency);case ExchangeRatesSuccess() when success != null:
return success(_that.baseCurrency,_that.snapshot,_that.isListLoading,_that.isRefreshing,_that.listError);case ExchangeRatesError() when error != null:
return error(_that.message,_that.baseCurrency);case _:
  return null;

}
}

}

/// @nodoc


class ExchangeRatesInitial implements ExchangeRatesState {
  const ExchangeRatesInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExchangeRatesInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExchangeRatesState.initial()';
}


}




/// @nodoc


class ExchangeRatesLoading implements ExchangeRatesState {
  const ExchangeRatesLoading({this.baseCurrency});
  

 final  CurrencyCode? baseCurrency;

/// Create a copy of ExchangeRatesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExchangeRatesLoadingCopyWith<ExchangeRatesLoading> get copyWith => _$ExchangeRatesLoadingCopyWithImpl<ExchangeRatesLoading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExchangeRatesLoading&&(identical(other.baseCurrency, baseCurrency) || other.baseCurrency == baseCurrency));
}


@override
int get hashCode => Object.hash(runtimeType,baseCurrency);

@override
String toString() {
  return 'ExchangeRatesState.loading(baseCurrency: $baseCurrency)';
}


}

/// @nodoc
abstract mixin class $ExchangeRatesLoadingCopyWith<$Res> implements $ExchangeRatesStateCopyWith<$Res> {
  factory $ExchangeRatesLoadingCopyWith(ExchangeRatesLoading value, $Res Function(ExchangeRatesLoading) _then) = _$ExchangeRatesLoadingCopyWithImpl;
@useResult
$Res call({
 CurrencyCode? baseCurrency
});




}
/// @nodoc
class _$ExchangeRatesLoadingCopyWithImpl<$Res>
    implements $ExchangeRatesLoadingCopyWith<$Res> {
  _$ExchangeRatesLoadingCopyWithImpl(this._self, this._then);

  final ExchangeRatesLoading _self;
  final $Res Function(ExchangeRatesLoading) _then;

/// Create a copy of ExchangeRatesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? baseCurrency = freezed,}) {
  return _then(ExchangeRatesLoading(
baseCurrency: freezed == baseCurrency ? _self.baseCurrency : baseCurrency // ignore: cast_nullable_to_non_nullable
as CurrencyCode?,
  ));
}


}

/// @nodoc


class ExchangeRatesSuccess implements ExchangeRatesState {
  const ExchangeRatesSuccess({required this.baseCurrency, this.snapshot, this.isListLoading = false, this.isRefreshing = false, this.listError});
  

 final  CurrencyCode baseCurrency;
 final  ExchangeRateSnapshot? snapshot;
@JsonKey() final  bool isListLoading;
@JsonKey() final  bool isRefreshing;
 final  String? listError;

/// Create a copy of ExchangeRatesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExchangeRatesSuccessCopyWith<ExchangeRatesSuccess> get copyWith => _$ExchangeRatesSuccessCopyWithImpl<ExchangeRatesSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExchangeRatesSuccess&&(identical(other.baseCurrency, baseCurrency) || other.baseCurrency == baseCurrency)&&(identical(other.snapshot, snapshot) || other.snapshot == snapshot)&&(identical(other.isListLoading, isListLoading) || other.isListLoading == isListLoading)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.listError, listError) || other.listError == listError));
}


@override
int get hashCode => Object.hash(runtimeType,baseCurrency,snapshot,isListLoading,isRefreshing,listError);

@override
String toString() {
  return 'ExchangeRatesState.success(baseCurrency: $baseCurrency, snapshot: $snapshot, isListLoading: $isListLoading, isRefreshing: $isRefreshing, listError: $listError)';
}


}

/// @nodoc
abstract mixin class $ExchangeRatesSuccessCopyWith<$Res> implements $ExchangeRatesStateCopyWith<$Res> {
  factory $ExchangeRatesSuccessCopyWith(ExchangeRatesSuccess value, $Res Function(ExchangeRatesSuccess) _then) = _$ExchangeRatesSuccessCopyWithImpl;
@useResult
$Res call({
 CurrencyCode baseCurrency, ExchangeRateSnapshot? snapshot, bool isListLoading, bool isRefreshing, String? listError
});




}
/// @nodoc
class _$ExchangeRatesSuccessCopyWithImpl<$Res>
    implements $ExchangeRatesSuccessCopyWith<$Res> {
  _$ExchangeRatesSuccessCopyWithImpl(this._self, this._then);

  final ExchangeRatesSuccess _self;
  final $Res Function(ExchangeRatesSuccess) _then;

/// Create a copy of ExchangeRatesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? baseCurrency = null,Object? snapshot = freezed,Object? isListLoading = null,Object? isRefreshing = null,Object? listError = freezed,}) {
  return _then(ExchangeRatesSuccess(
baseCurrency: null == baseCurrency ? _self.baseCurrency : baseCurrency // ignore: cast_nullable_to_non_nullable
as CurrencyCode,snapshot: freezed == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as ExchangeRateSnapshot?,isListLoading: null == isListLoading ? _self.isListLoading : isListLoading // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,listError: freezed == listError ? _self.listError : listError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class ExchangeRatesError implements ExchangeRatesState {
  const ExchangeRatesError({required this.message, this.baseCurrency});
  

 final  String message;
 final  CurrencyCode? baseCurrency;

/// Create a copy of ExchangeRatesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExchangeRatesErrorCopyWith<ExchangeRatesError> get copyWith => _$ExchangeRatesErrorCopyWithImpl<ExchangeRatesError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExchangeRatesError&&(identical(other.message, message) || other.message == message)&&(identical(other.baseCurrency, baseCurrency) || other.baseCurrency == baseCurrency));
}


@override
int get hashCode => Object.hash(runtimeType,message,baseCurrency);

@override
String toString() {
  return 'ExchangeRatesState.error(message: $message, baseCurrency: $baseCurrency)';
}


}

/// @nodoc
abstract mixin class $ExchangeRatesErrorCopyWith<$Res> implements $ExchangeRatesStateCopyWith<$Res> {
  factory $ExchangeRatesErrorCopyWith(ExchangeRatesError value, $Res Function(ExchangeRatesError) _then) = _$ExchangeRatesErrorCopyWithImpl;
@useResult
$Res call({
 String message, CurrencyCode? baseCurrency
});




}
/// @nodoc
class _$ExchangeRatesErrorCopyWithImpl<$Res>
    implements $ExchangeRatesErrorCopyWith<$Res> {
  _$ExchangeRatesErrorCopyWithImpl(this._self, this._then);

  final ExchangeRatesError _self;
  final $Res Function(ExchangeRatesError) _then;

/// Create a copy of ExchangeRatesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,Object? baseCurrency = freezed,}) {
  return _then(ExchangeRatesError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,baseCurrency: freezed == baseCurrency ? _self.baseCurrency : baseCurrency // ignore: cast_nullable_to_non_nullable
as CurrencyCode?,
  ));
}


}

// dart format on
