// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'async_view_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AsyncViewState<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AsyncViewState<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AsyncViewState<$T>()';
}


}

/// @nodoc
class $AsyncViewStateCopyWith<T,$Res>  {
$AsyncViewStateCopyWith(AsyncViewState<T> _, $Res Function(AsyncViewState<T>) __);
}


/// Adds pattern-matching-related methods to [AsyncViewState].
extension AsyncViewStatePatterns<T> on AsyncViewState<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AsyncViewStateLoading<T> value)?  loading,TResult Function( AsyncViewStateData<T> value)?  data,TResult Function( AsyncViewStateEmpty<T> value)?  empty,TResult Function( AsyncViewStateError<T> value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AsyncViewStateLoading() when loading != null:
return loading(_that);case AsyncViewStateData() when data != null:
return data(_that);case AsyncViewStateEmpty() when empty != null:
return empty(_that);case AsyncViewStateError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AsyncViewStateLoading<T> value)  loading,required TResult Function( AsyncViewStateData<T> value)  data,required TResult Function( AsyncViewStateEmpty<T> value)  empty,required TResult Function( AsyncViewStateError<T> value)  error,}){
final _that = this;
switch (_that) {
case AsyncViewStateLoading():
return loading(_that);case AsyncViewStateData():
return data(_that);case AsyncViewStateEmpty():
return empty(_that);case AsyncViewStateError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AsyncViewStateLoading<T> value)?  loading,TResult? Function( AsyncViewStateData<T> value)?  data,TResult? Function( AsyncViewStateEmpty<T> value)?  empty,TResult? Function( AsyncViewStateError<T> value)?  error,}){
final _that = this;
switch (_that) {
case AsyncViewStateLoading() when loading != null:
return loading(_that);case AsyncViewStateData() when data != null:
return data(_that);case AsyncViewStateEmpty() when empty != null:
return empty(_that);case AsyncViewStateError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( T data)?  data,TResult Function()?  empty,TResult Function( Failure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AsyncViewStateLoading() when loading != null:
return loading();case AsyncViewStateData() when data != null:
return data(_that.data);case AsyncViewStateEmpty() when empty != null:
return empty();case AsyncViewStateError() when error != null:
return error(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( T data)  data,required TResult Function()  empty,required TResult Function( Failure failure)  error,}) {final _that = this;
switch (_that) {
case AsyncViewStateLoading():
return loading();case AsyncViewStateData():
return data(_that.data);case AsyncViewStateEmpty():
return empty();case AsyncViewStateError():
return error(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( T data)?  data,TResult? Function()?  empty,TResult? Function( Failure failure)?  error,}) {final _that = this;
switch (_that) {
case AsyncViewStateLoading() when loading != null:
return loading();case AsyncViewStateData() when data != null:
return data(_that.data);case AsyncViewStateEmpty() when empty != null:
return empty();case AsyncViewStateError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class AsyncViewStateLoading<T> implements AsyncViewState<T> {
  const AsyncViewStateLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AsyncViewStateLoading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AsyncViewState<$T>.loading()';
}


}




/// @nodoc


class AsyncViewStateData<T> implements AsyncViewState<T> {
  const AsyncViewStateData(this.data);
  

 final  T data;

/// Create a copy of AsyncViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AsyncViewStateDataCopyWith<T, AsyncViewStateData<T>> get copyWith => _$AsyncViewStateDataCopyWithImpl<T, AsyncViewStateData<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AsyncViewStateData<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'AsyncViewState<$T>.data(data: $data)';
}


}

/// @nodoc
abstract mixin class $AsyncViewStateDataCopyWith<T,$Res> implements $AsyncViewStateCopyWith<T, $Res> {
  factory $AsyncViewStateDataCopyWith(AsyncViewStateData<T> value, $Res Function(AsyncViewStateData<T>) _then) = _$AsyncViewStateDataCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$AsyncViewStateDataCopyWithImpl<T,$Res>
    implements $AsyncViewStateDataCopyWith<T, $Res> {
  _$AsyncViewStateDataCopyWithImpl(this._self, this._then);

  final AsyncViewStateData<T> _self;
  final $Res Function(AsyncViewStateData<T>) _then;

/// Create a copy of AsyncViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(AsyncViewStateData<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class AsyncViewStateEmpty<T> implements AsyncViewState<T> {
  const AsyncViewStateEmpty();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AsyncViewStateEmpty<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AsyncViewState<$T>.empty()';
}


}




/// @nodoc


class AsyncViewStateError<T> implements AsyncViewState<T> {
  const AsyncViewStateError(this.failure);
  

 final  Failure failure;

/// Create a copy of AsyncViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AsyncViewStateErrorCopyWith<T, AsyncViewStateError<T>> get copyWith => _$AsyncViewStateErrorCopyWithImpl<T, AsyncViewStateError<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AsyncViewStateError<T>&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'AsyncViewState<$T>.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $AsyncViewStateErrorCopyWith<T,$Res> implements $AsyncViewStateCopyWith<T, $Res> {
  factory $AsyncViewStateErrorCopyWith(AsyncViewStateError<T> value, $Res Function(AsyncViewStateError<T>) _then) = _$AsyncViewStateErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$AsyncViewStateErrorCopyWithImpl<T,$Res>
    implements $AsyncViewStateErrorCopyWith<T, $Res> {
  _$AsyncViewStateErrorCopyWithImpl(this._self, this._then);

  final AsyncViewStateError<T> _self;
  final $Res Function(AsyncViewStateError<T>) _then;

/// Create a copy of AsyncViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(AsyncViewStateError<T>(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of AsyncViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
