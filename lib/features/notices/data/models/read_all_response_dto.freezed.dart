// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'read_all_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReadAllResponseDto {

 int get updated;
/// Create a copy of ReadAllResponseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadAllResponseDtoCopyWith<ReadAllResponseDto> get copyWith => _$ReadAllResponseDtoCopyWithImpl<ReadAllResponseDto>(this as ReadAllResponseDto, _$identity);

  /// Serializes this ReadAllResponseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReadAllResponseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadAllResponseDto&&(identical(other.updated, _this.updated) || other.updated == _this.updated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReadAllResponseDto;
  return Object.hash(runtimeType,_this.updated);
}

@override
String toString() {
  final _this = this as ReadAllResponseDto;
  return 'ReadAllResponseDto(updated: ${_this.updated})';
}


}

/// @nodoc
abstract mixin class $ReadAllResponseDtoCopyWith<$Res>  {
  factory $ReadAllResponseDtoCopyWith(ReadAllResponseDto value, $Res Function(ReadAllResponseDto) _then) = _$ReadAllResponseDtoCopyWithImpl;
@useResult
$Res call({
 int updated
});




}
/// @nodoc
class _$ReadAllResponseDtoCopyWithImpl<$Res>
    implements $ReadAllResponseDtoCopyWith<$Res> {
  _$ReadAllResponseDtoCopyWithImpl(this._self, this._then);

  final ReadAllResponseDto _self;
  final $Res Function(ReadAllResponseDto) _then;

/// Create a copy of ReadAllResponseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? updated = null,}) {
  return _then(ReadAllResponseDto(
updated: null == updated ? _self.updated : updated // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ReadAllResponseDto].
extension ReadAllResponseDtoPatterns on ReadAllResponseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadAllResponseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadAllResponseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadAllResponseDto value)  $default,){
final _that = this;
switch (_that) {
case _ReadAllResponseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadAllResponseDto value)?  $default,){
final _that = this;
switch (_that) {
case _ReadAllResponseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int updated)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadAllResponseDto() when $default != null:
return $default(_that.updated);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int updated)  $default,) {final _that = this;
switch (_that) {
case _ReadAllResponseDto():
return $default(_that.updated);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int updated)?  $default,) {final _that = this;
switch (_that) {
case _ReadAllResponseDto() when $default != null:
return $default(_that.updated);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReadAllResponseDto implements ReadAllResponseDto {
  const _ReadAllResponseDto({required this.updated});
  factory _ReadAllResponseDto.fromJson(Map<String, dynamic> json) => _$ReadAllResponseDtoFromJson(json);

@override final  int updated;

/// Create a copy of ReadAllResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadAllResponseDtoCopyWith<_ReadAllResponseDto> get copyWith => __$ReadAllResponseDtoCopyWithImpl<_ReadAllResponseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReadAllResponseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadAllResponseDto&&(identical(other.updated, updated) || other.updated == updated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,updated);
}

@override
String toString() {
    return 'ReadAllResponseDto(updated: $updated)';
}


}

/// @nodoc
abstract mixin class _$ReadAllResponseDtoCopyWith<$Res> implements $ReadAllResponseDtoCopyWith<$Res> {
  factory _$ReadAllResponseDtoCopyWith(_ReadAllResponseDto value, $Res Function(_ReadAllResponseDto) _then) = __$ReadAllResponseDtoCopyWithImpl;
@override @useResult
$Res call({
 int updated
});




}
/// @nodoc
class __$ReadAllResponseDtoCopyWithImpl<$Res>
    implements _$ReadAllResponseDtoCopyWith<$Res> {
  __$ReadAllResponseDtoCopyWithImpl(this._self, this._then);

  final _ReadAllResponseDto _self;
  final $Res Function(_ReadAllResponseDto) _then;

/// Create a copy of ReadAllResponseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? updated = null,}) {
  return _then(_ReadAllResponseDto(
updated: null == updated ? _self.updated : updated // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
