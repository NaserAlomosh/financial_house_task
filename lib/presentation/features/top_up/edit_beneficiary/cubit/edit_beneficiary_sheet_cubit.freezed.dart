// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edit_beneficiary_sheet_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EditBeneficiarySheetState {

 bool get isLoading;
/// Create a copy of EditBeneficiarySheetState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditBeneficiarySheetStateCopyWith<EditBeneficiarySheetState> get copyWith => _$EditBeneficiarySheetStateCopyWithImpl<EditBeneficiarySheetState>(this as EditBeneficiarySheetState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditBeneficiarySheetState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading);

@override
String toString() {
  return 'EditBeneficiarySheetState(isLoading: $isLoading)';
}


}

/// @nodoc
abstract mixin class $EditBeneficiarySheetStateCopyWith<$Res>  {
  factory $EditBeneficiarySheetStateCopyWith(EditBeneficiarySheetState value, $Res Function(EditBeneficiarySheetState) _then) = _$EditBeneficiarySheetStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading
});




}
/// @nodoc
class _$EditBeneficiarySheetStateCopyWithImpl<$Res>
    implements $EditBeneficiarySheetStateCopyWith<$Res> {
  _$EditBeneficiarySheetStateCopyWithImpl(this._self, this._then);

  final EditBeneficiarySheetState _self;
  final $Res Function(EditBeneficiarySheetState) _then;

/// Create a copy of EditBeneficiarySheetState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [EditBeneficiarySheetState].
extension EditBeneficiarySheetStatePatterns on EditBeneficiarySheetState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EditBeneficiarySheetState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EditBeneficiarySheetState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EditBeneficiarySheetState value)  $default,){
final _that = this;
switch (_that) {
case _EditBeneficiarySheetState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EditBeneficiarySheetState value)?  $default,){
final _that = this;
switch (_that) {
case _EditBeneficiarySheetState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EditBeneficiarySheetState() when $default != null:
return $default(_that.isLoading);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading)  $default,) {final _that = this;
switch (_that) {
case _EditBeneficiarySheetState():
return $default(_that.isLoading);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading)?  $default,) {final _that = this;
switch (_that) {
case _EditBeneficiarySheetState() when $default != null:
return $default(_that.isLoading);case _:
  return null;

}
}

}

/// @nodoc


class _EditBeneficiarySheetState implements EditBeneficiarySheetState {
  const _EditBeneficiarySheetState({this.isLoading = false});
  

@override@JsonKey() final  bool isLoading;

/// Create a copy of EditBeneficiarySheetState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EditBeneficiarySheetStateCopyWith<_EditBeneficiarySheetState> get copyWith => __$EditBeneficiarySheetStateCopyWithImpl<_EditBeneficiarySheetState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EditBeneficiarySheetState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading);

@override
String toString() {
  return 'EditBeneficiarySheetState(isLoading: $isLoading)';
}


}

/// @nodoc
abstract mixin class _$EditBeneficiarySheetStateCopyWith<$Res> implements $EditBeneficiarySheetStateCopyWith<$Res> {
  factory _$EditBeneficiarySheetStateCopyWith(_EditBeneficiarySheetState value, $Res Function(_EditBeneficiarySheetState) _then) = __$EditBeneficiarySheetStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading
});




}
/// @nodoc
class __$EditBeneficiarySheetStateCopyWithImpl<$Res>
    implements _$EditBeneficiarySheetStateCopyWith<$Res> {
  __$EditBeneficiarySheetStateCopyWithImpl(this._self, this._then);

  final _EditBeneficiarySheetState _self;
  final $Res Function(_EditBeneficiarySheetState) _then;

/// Create a copy of EditBeneficiarySheetState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,}) {
  return _then(_EditBeneficiarySheetState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
