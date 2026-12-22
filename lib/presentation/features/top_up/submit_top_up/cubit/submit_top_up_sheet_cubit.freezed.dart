// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_top_up_sheet_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SubmitTopUpSheetState {

 bool get isLoading; int? get selectedAmountFils;
/// Create a copy of SubmitTopUpSheetState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubmitTopUpSheetStateCopyWith<SubmitTopUpSheetState> get copyWith => _$SubmitTopUpSheetStateCopyWithImpl<SubmitTopUpSheetState>(this as SubmitTopUpSheetState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubmitTopUpSheetState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.selectedAmountFils, selectedAmountFils) || other.selectedAmountFils == selectedAmountFils));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,selectedAmountFils);

@override
String toString() {
  return 'SubmitTopUpSheetState(isLoading: $isLoading, selectedAmountFils: $selectedAmountFils)';
}


}

/// @nodoc
abstract mixin class $SubmitTopUpSheetStateCopyWith<$Res>  {
  factory $SubmitTopUpSheetStateCopyWith(SubmitTopUpSheetState value, $Res Function(SubmitTopUpSheetState) _then) = _$SubmitTopUpSheetStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, int? selectedAmountFils
});




}
/// @nodoc
class _$SubmitTopUpSheetStateCopyWithImpl<$Res>
    implements $SubmitTopUpSheetStateCopyWith<$Res> {
  _$SubmitTopUpSheetStateCopyWithImpl(this._self, this._then);

  final SubmitTopUpSheetState _self;
  final $Res Function(SubmitTopUpSheetState) _then;

/// Create a copy of SubmitTopUpSheetState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? selectedAmountFils = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,selectedAmountFils: freezed == selectedAmountFils ? _self.selectedAmountFils : selectedAmountFils // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [SubmitTopUpSheetState].
extension SubmitTopUpSheetStatePatterns on SubmitTopUpSheetState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubmitTopUpSheetState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubmitTopUpSheetState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubmitTopUpSheetState value)  $default,){
final _that = this;
switch (_that) {
case _SubmitTopUpSheetState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubmitTopUpSheetState value)?  $default,){
final _that = this;
switch (_that) {
case _SubmitTopUpSheetState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  int? selectedAmountFils)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubmitTopUpSheetState() when $default != null:
return $default(_that.isLoading,_that.selectedAmountFils);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  int? selectedAmountFils)  $default,) {final _that = this;
switch (_that) {
case _SubmitTopUpSheetState():
return $default(_that.isLoading,_that.selectedAmountFils);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  int? selectedAmountFils)?  $default,) {final _that = this;
switch (_that) {
case _SubmitTopUpSheetState() when $default != null:
return $default(_that.isLoading,_that.selectedAmountFils);case _:
  return null;

}
}

}

/// @nodoc


class _SubmitTopUpSheetState implements SubmitTopUpSheetState {
  const _SubmitTopUpSheetState({this.isLoading = false, this.selectedAmountFils});
  

@override@JsonKey() final  bool isLoading;
@override final  int? selectedAmountFils;

/// Create a copy of SubmitTopUpSheetState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubmitTopUpSheetStateCopyWith<_SubmitTopUpSheetState> get copyWith => __$SubmitTopUpSheetStateCopyWithImpl<_SubmitTopUpSheetState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubmitTopUpSheetState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.selectedAmountFils, selectedAmountFils) || other.selectedAmountFils == selectedAmountFils));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,selectedAmountFils);

@override
String toString() {
  return 'SubmitTopUpSheetState(isLoading: $isLoading, selectedAmountFils: $selectedAmountFils)';
}


}

/// @nodoc
abstract mixin class _$SubmitTopUpSheetStateCopyWith<$Res> implements $SubmitTopUpSheetStateCopyWith<$Res> {
  factory _$SubmitTopUpSheetStateCopyWith(_SubmitTopUpSheetState value, $Res Function(_SubmitTopUpSheetState) _then) = __$SubmitTopUpSheetStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, int? selectedAmountFils
});




}
/// @nodoc
class __$SubmitTopUpSheetStateCopyWithImpl<$Res>
    implements _$SubmitTopUpSheetStateCopyWith<$Res> {
  __$SubmitTopUpSheetStateCopyWithImpl(this._self, this._then);

  final _SubmitTopUpSheetState _self;
  final $Res Function(_SubmitTopUpSheetState) _then;

/// Create a copy of SubmitTopUpSheetState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? selectedAmountFils = freezed,}) {
  return _then(_SubmitTopUpSheetState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,selectedAmountFils: freezed == selectedAmountFils ? _self.selectedAmountFils : selectedAmountFils // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
