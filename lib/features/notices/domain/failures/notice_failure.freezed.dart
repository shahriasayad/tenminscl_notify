// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NoticeFailure()';
}


}

/// @nodoc
class $NoticeFailureCopyWith<$Res>  {
$NoticeFailureCopyWith(NoticeFailure _, $Res Function(NoticeFailure) __);
}


/// Adds pattern-matching-related methods to [NoticeFailure].
extension NoticeFailurePatterns on NoticeFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NoticeNetworkFailure value)?  network,TResult Function( NoticeNotFoundFailure value)?  notFound,TResult Function( NoticeStorageFailure value)?  storage,TResult Function( NoticeUnexpectedFailure value)?  unexpected,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NoticeNetworkFailure() when network != null:
return network(_that);case NoticeNotFoundFailure() when notFound != null:
return notFound(_that);case NoticeStorageFailure() when storage != null:
return storage(_that);case NoticeUnexpectedFailure() when unexpected != null:
return unexpected(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NoticeNetworkFailure value)  network,required TResult Function( NoticeNotFoundFailure value)  notFound,required TResult Function( NoticeStorageFailure value)  storage,required TResult Function( NoticeUnexpectedFailure value)  unexpected,}){
final _that = this;
switch (_that) {
case NoticeNetworkFailure():
return network(_that);case NoticeNotFoundFailure():
return notFound(_that);case NoticeStorageFailure():
return storage(_that);case NoticeUnexpectedFailure():
return unexpected(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NoticeNetworkFailure value)?  network,TResult? Function( NoticeNotFoundFailure value)?  notFound,TResult? Function( NoticeStorageFailure value)?  storage,TResult? Function( NoticeUnexpectedFailure value)?  unexpected,}){
final _that = this;
switch (_that) {
case NoticeNetworkFailure() when network != null:
return network(_that);case NoticeNotFoundFailure() when notFound != null:
return notFound(_that);case NoticeStorageFailure() when storage != null:
return storage(_that);case NoticeUnexpectedFailure() when unexpected != null:
return unexpected(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String message)?  network,TResult Function( String id)?  notFound,TResult Function( String message)?  storage,TResult Function( String message)?  unexpected,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NoticeNetworkFailure() when network != null:
return network(_that.message);case NoticeNotFoundFailure() when notFound != null:
return notFound(_that.id);case NoticeStorageFailure() when storage != null:
return storage(_that.message);case NoticeUnexpectedFailure() when unexpected != null:
return unexpected(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String message)  network,required TResult Function( String id)  notFound,required TResult Function( String message)  storage,required TResult Function( String message)  unexpected,}) {final _that = this;
switch (_that) {
case NoticeNetworkFailure():
return network(_that.message);case NoticeNotFoundFailure():
return notFound(_that.id);case NoticeStorageFailure():
return storage(_that.message);case NoticeUnexpectedFailure():
return unexpected(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String message)?  network,TResult? Function( String id)?  notFound,TResult? Function( String message)?  storage,TResult? Function( String message)?  unexpected,}) {final _that = this;
switch (_that) {
case NoticeNetworkFailure() when network != null:
return network(_that.message);case NoticeNotFoundFailure() when notFound != null:
return notFound(_that.id);case NoticeStorageFailure() when storage != null:
return storage(_that.message);case NoticeUnexpectedFailure() when unexpected != null:
return unexpected(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class NoticeNetworkFailure implements NoticeFailure {
  const NoticeNetworkFailure({required this.message});
  

 final  String message;

/// Create a copy of NoticeFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeNetworkFailureCopyWith<NoticeNetworkFailure> get copyWith => _$NoticeNetworkFailureCopyWithImpl<NoticeNetworkFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeNetworkFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'NoticeFailure.network(message: $message)';
}


}

/// @nodoc
abstract mixin class $NoticeNetworkFailureCopyWith<$Res> implements $NoticeFailureCopyWith<$Res> {
  factory $NoticeNetworkFailureCopyWith(NoticeNetworkFailure value, $Res Function(NoticeNetworkFailure) _then) = _$NoticeNetworkFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$NoticeNetworkFailureCopyWithImpl<$Res>
    implements $NoticeNetworkFailureCopyWith<$Res> {
  _$NoticeNetworkFailureCopyWithImpl(this._self, this._then);

  final NoticeNetworkFailure _self;
  final $Res Function(NoticeNetworkFailure) _then;

/// Create a copy of NoticeFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(NoticeNetworkFailure(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class NoticeNotFoundFailure implements NoticeFailure {
  const NoticeNotFoundFailure({required this.id});
  

 final  String id;

/// Create a copy of NoticeFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeNotFoundFailureCopyWith<NoticeNotFoundFailure> get copyWith => _$NoticeNotFoundFailureCopyWithImpl<NoticeNotFoundFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeNotFoundFailure&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'NoticeFailure.notFound(id: $id)';
}


}

/// @nodoc
abstract mixin class $NoticeNotFoundFailureCopyWith<$Res> implements $NoticeFailureCopyWith<$Res> {
  factory $NoticeNotFoundFailureCopyWith(NoticeNotFoundFailure value, $Res Function(NoticeNotFoundFailure) _then) = _$NoticeNotFoundFailureCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$NoticeNotFoundFailureCopyWithImpl<$Res>
    implements $NoticeNotFoundFailureCopyWith<$Res> {
  _$NoticeNotFoundFailureCopyWithImpl(this._self, this._then);

  final NoticeNotFoundFailure _self;
  final $Res Function(NoticeNotFoundFailure) _then;

/// Create a copy of NoticeFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(NoticeNotFoundFailure(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class NoticeStorageFailure implements NoticeFailure {
  const NoticeStorageFailure({required this.message});
  

 final  String message;

/// Create a copy of NoticeFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeStorageFailureCopyWith<NoticeStorageFailure> get copyWith => _$NoticeStorageFailureCopyWithImpl<NoticeStorageFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeStorageFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'NoticeFailure.storage(message: $message)';
}


}

/// @nodoc
abstract mixin class $NoticeStorageFailureCopyWith<$Res> implements $NoticeFailureCopyWith<$Res> {
  factory $NoticeStorageFailureCopyWith(NoticeStorageFailure value, $Res Function(NoticeStorageFailure) _then) = _$NoticeStorageFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$NoticeStorageFailureCopyWithImpl<$Res>
    implements $NoticeStorageFailureCopyWith<$Res> {
  _$NoticeStorageFailureCopyWithImpl(this._self, this._then);

  final NoticeStorageFailure _self;
  final $Res Function(NoticeStorageFailure) _then;

/// Create a copy of NoticeFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(NoticeStorageFailure(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class NoticeUnexpectedFailure implements NoticeFailure {
  const NoticeUnexpectedFailure({required this.message});
  

 final  String message;

/// Create a copy of NoticeFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeUnexpectedFailureCopyWith<NoticeUnexpectedFailure> get copyWith => _$NoticeUnexpectedFailureCopyWithImpl<NoticeUnexpectedFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeUnexpectedFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'NoticeFailure.unexpected(message: $message)';
}


}

/// @nodoc
abstract mixin class $NoticeUnexpectedFailureCopyWith<$Res> implements $NoticeFailureCopyWith<$Res> {
  factory $NoticeUnexpectedFailureCopyWith(NoticeUnexpectedFailure value, $Res Function(NoticeUnexpectedFailure) _then) = _$NoticeUnexpectedFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$NoticeUnexpectedFailureCopyWithImpl<$Res>
    implements $NoticeUnexpectedFailureCopyWith<$Res> {
  _$NoticeUnexpectedFailureCopyWithImpl(this._self, this._then);

  final NoticeUnexpectedFailure _self;
  final $Res Function(NoticeUnexpectedFailure) _then;

/// Create a copy of NoticeFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(NoticeUnexpectedFailure(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
