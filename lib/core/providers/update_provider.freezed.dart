// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppUpdateStatus {

 bool get isUpdateRequired; bool get isUpdateAvailable; String? get storeUrl;
/// Create a copy of AppUpdateStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppUpdateStatusCopyWith<AppUpdateStatus> get copyWith => _$AppUpdateStatusCopyWithImpl<AppUpdateStatus>(this as AppUpdateStatus, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppUpdateStatus&&(identical(other.isUpdateRequired, isUpdateRequired) || other.isUpdateRequired == isUpdateRequired)&&(identical(other.isUpdateAvailable, isUpdateAvailable) || other.isUpdateAvailable == isUpdateAvailable)&&(identical(other.storeUrl, storeUrl) || other.storeUrl == storeUrl));
}


@override
int get hashCode => Object.hash(runtimeType,isUpdateRequired,isUpdateAvailable,storeUrl);

@override
String toString() {
  return 'AppUpdateStatus(isUpdateRequired: $isUpdateRequired, isUpdateAvailable: $isUpdateAvailable, storeUrl: $storeUrl)';
}


}

/// @nodoc
abstract mixin class $AppUpdateStatusCopyWith<$Res>  {
  factory $AppUpdateStatusCopyWith(AppUpdateStatus value, $Res Function(AppUpdateStatus) _then) = _$AppUpdateStatusCopyWithImpl;
@useResult
$Res call({
 bool isUpdateRequired, bool isUpdateAvailable, String? storeUrl
});




}
/// @nodoc
class _$AppUpdateStatusCopyWithImpl<$Res>
    implements $AppUpdateStatusCopyWith<$Res> {
  _$AppUpdateStatusCopyWithImpl(this._self, this._then);

  final AppUpdateStatus _self;
  final $Res Function(AppUpdateStatus) _then;

/// Create a copy of AppUpdateStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isUpdateRequired = null,Object? isUpdateAvailable = null,Object? storeUrl = freezed,}) {
  return _then(_self.copyWith(
isUpdateRequired: null == isUpdateRequired ? _self.isUpdateRequired : isUpdateRequired // ignore: cast_nullable_to_non_nullable
as bool,isUpdateAvailable: null == isUpdateAvailable ? _self.isUpdateAvailable : isUpdateAvailable // ignore: cast_nullable_to_non_nullable
as bool,storeUrl: freezed == storeUrl ? _self.storeUrl : storeUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppUpdateStatus].
extension AppUpdateStatusPatterns on AppUpdateStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppUpdateStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppUpdateStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppUpdateStatus value)  $default,){
final _that = this;
switch (_that) {
case _AppUpdateStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppUpdateStatus value)?  $default,){
final _that = this;
switch (_that) {
case _AppUpdateStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isUpdateRequired,  bool isUpdateAvailable,  String? storeUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppUpdateStatus() when $default != null:
return $default(_that.isUpdateRequired,_that.isUpdateAvailable,_that.storeUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isUpdateRequired,  bool isUpdateAvailable,  String? storeUrl)  $default,) {final _that = this;
switch (_that) {
case _AppUpdateStatus():
return $default(_that.isUpdateRequired,_that.isUpdateAvailable,_that.storeUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isUpdateRequired,  bool isUpdateAvailable,  String? storeUrl)?  $default,) {final _that = this;
switch (_that) {
case _AppUpdateStatus() when $default != null:
return $default(_that.isUpdateRequired,_that.isUpdateAvailable,_that.storeUrl);case _:
  return null;

}
}

}

/// @nodoc


class _AppUpdateStatus implements AppUpdateStatus {
  const _AppUpdateStatus({this.isUpdateRequired = false, this.isUpdateAvailable = false, this.storeUrl});
  

@override@JsonKey() final  bool isUpdateRequired;
@override@JsonKey() final  bool isUpdateAvailable;
@override final  String? storeUrl;

/// Create a copy of AppUpdateStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppUpdateStatusCopyWith<_AppUpdateStatus> get copyWith => __$AppUpdateStatusCopyWithImpl<_AppUpdateStatus>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppUpdateStatus&&(identical(other.isUpdateRequired, isUpdateRequired) || other.isUpdateRequired == isUpdateRequired)&&(identical(other.isUpdateAvailable, isUpdateAvailable) || other.isUpdateAvailable == isUpdateAvailable)&&(identical(other.storeUrl, storeUrl) || other.storeUrl == storeUrl));
}


@override
int get hashCode => Object.hash(runtimeType,isUpdateRequired,isUpdateAvailable,storeUrl);

@override
String toString() {
  return 'AppUpdateStatus(isUpdateRequired: $isUpdateRequired, isUpdateAvailable: $isUpdateAvailable, storeUrl: $storeUrl)';
}


}

/// @nodoc
abstract mixin class _$AppUpdateStatusCopyWith<$Res> implements $AppUpdateStatusCopyWith<$Res> {
  factory _$AppUpdateStatusCopyWith(_AppUpdateStatus value, $Res Function(_AppUpdateStatus) _then) = __$AppUpdateStatusCopyWithImpl;
@override @useResult
$Res call({
 bool isUpdateRequired, bool isUpdateAvailable, String? storeUrl
});




}
/// @nodoc
class __$AppUpdateStatusCopyWithImpl<$Res>
    implements _$AppUpdateStatusCopyWith<$Res> {
  __$AppUpdateStatusCopyWithImpl(this._self, this._then);

  final _AppUpdateStatus _self;
  final $Res Function(_AppUpdateStatus) _then;

/// Create a copy of AppUpdateStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isUpdateRequired = null,Object? isUpdateAvailable = null,Object? storeUrl = freezed,}) {
  return _then(_AppUpdateStatus(
isUpdateRequired: null == isUpdateRequired ? _self.isUpdateRequired : isUpdateRequired // ignore: cast_nullable_to_non_nullable
as bool,isUpdateAvailable: null == isUpdateAvailable ? _self.isUpdateAvailable : isUpdateAvailable // ignore: cast_nullable_to_non_nullable
as bool,storeUrl: freezed == storeUrl ? _self.storeUrl : storeUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
