// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_ui_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeMutationFailure {

 NoticeFailure get failure;
/// Create a copy of NoticeMutationFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeMutationFailureCopyWith<NoticeMutationFailure> get copyWith => _$NoticeMutationFailureCopyWithImpl<NoticeMutationFailure>(this as NoticeMutationFailure, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeMutationFailure;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeMutationFailure&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as NoticeMutationFailure;
  return Object.hash(runtimeType,_this.failure);
}

@override
String toString() {
  final _this = this as NoticeMutationFailure;
  return 'NoticeMutationFailure(failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $NoticeMutationFailureCopyWith<$Res>  {
  factory $NoticeMutationFailureCopyWith(NoticeMutationFailure value, $Res Function(NoticeMutationFailure) _then) = _$NoticeMutationFailureCopyWithImpl;
@useResult
$Res call({
 NoticeFailure failure
});


$NoticeFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$NoticeMutationFailureCopyWithImpl<$Res>
    implements $NoticeMutationFailureCopyWith<$Res> {
  _$NoticeMutationFailureCopyWithImpl(this._self, this._then);

  final NoticeMutationFailure _self;
  final $Res Function(NoticeMutationFailure) _then;

/// Create a copy of NoticeMutationFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? failure = null,}) {
  return _then(_self.copyWith(
failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as NoticeFailure,
  ));
}
/// Create a copy of NoticeMutationFailure
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFailureCopyWith<$Res> get failure {
  
  return $NoticeFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticeMutationFailure].
extension NoticeMutationFailurePatterns on NoticeMutationFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MarkAsReadMutationFailure value)?  markAsRead,TResult Function( MarkAsUnreadMutationFailure value)?  markAsUnread,TResult Function( MarkAllAsReadMutationFailure value)?  markAllAsRead,TResult Function( RefreshMutationFailure value)?  refresh,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MarkAsReadMutationFailure() when markAsRead != null:
return markAsRead(_that);case MarkAsUnreadMutationFailure() when markAsUnread != null:
return markAsUnread(_that);case MarkAllAsReadMutationFailure() when markAllAsRead != null:
return markAllAsRead(_that);case RefreshMutationFailure() when refresh != null:
return refresh(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MarkAsReadMutationFailure value)  markAsRead,required TResult Function( MarkAsUnreadMutationFailure value)  markAsUnread,required TResult Function( MarkAllAsReadMutationFailure value)  markAllAsRead,required TResult Function( RefreshMutationFailure value)  refresh,}){
final _that = this;
switch (_that) {
case MarkAsReadMutationFailure():
return markAsRead(_that);case MarkAsUnreadMutationFailure():
return markAsUnread(_that);case MarkAllAsReadMutationFailure():
return markAllAsRead(_that);case RefreshMutationFailure():
return refresh(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MarkAsReadMutationFailure value)?  markAsRead,TResult? Function( MarkAsUnreadMutationFailure value)?  markAsUnread,TResult? Function( MarkAllAsReadMutationFailure value)?  markAllAsRead,TResult? Function( RefreshMutationFailure value)?  refresh,}){
final _that = this;
switch (_that) {
case MarkAsReadMutationFailure() when markAsRead != null:
return markAsRead(_that);case MarkAsUnreadMutationFailure() when markAsUnread != null:
return markAsUnread(_that);case MarkAllAsReadMutationFailure() when markAllAsRead != null:
return markAllAsRead(_that);case RefreshMutationFailure() when refresh != null:
return refresh(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String noticeId,  NoticeFailure failure)?  markAsRead,TResult Function( String noticeId,  NoticeFailure failure)?  markAsUnread,TResult Function( NoticeFailure failure)?  markAllAsRead,TResult Function( NoticeFailure failure)?  refresh,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MarkAsReadMutationFailure() when markAsRead != null:
return markAsRead(_that.noticeId,_that.failure);case MarkAsUnreadMutationFailure() when markAsUnread != null:
return markAsUnread(_that.noticeId,_that.failure);case MarkAllAsReadMutationFailure() when markAllAsRead != null:
return markAllAsRead(_that.failure);case RefreshMutationFailure() when refresh != null:
return refresh(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String noticeId,  NoticeFailure failure)  markAsRead,required TResult Function( String noticeId,  NoticeFailure failure)  markAsUnread,required TResult Function( NoticeFailure failure)  markAllAsRead,required TResult Function( NoticeFailure failure)  refresh,}) {final _that = this;
switch (_that) {
case MarkAsReadMutationFailure():
return markAsRead(_that.noticeId,_that.failure);case MarkAsUnreadMutationFailure():
return markAsUnread(_that.noticeId,_that.failure);case MarkAllAsReadMutationFailure():
return markAllAsRead(_that.failure);case RefreshMutationFailure():
return refresh(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String noticeId,  NoticeFailure failure)?  markAsRead,TResult? Function( String noticeId,  NoticeFailure failure)?  markAsUnread,TResult? Function( NoticeFailure failure)?  markAllAsRead,TResult? Function( NoticeFailure failure)?  refresh,}) {final _that = this;
switch (_that) {
case MarkAsReadMutationFailure() when markAsRead != null:
return markAsRead(_that.noticeId,_that.failure);case MarkAsUnreadMutationFailure() when markAsUnread != null:
return markAsUnread(_that.noticeId,_that.failure);case MarkAllAsReadMutationFailure() when markAllAsRead != null:
return markAllAsRead(_that.failure);case RefreshMutationFailure() when refresh != null:
return refresh(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class MarkAsReadMutationFailure implements NoticeMutationFailure {
  const MarkAsReadMutationFailure({required this.noticeId, required this.failure});
  

 final  String noticeId;
@override final  NoticeFailure failure;

/// Create a copy of NoticeMutationFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkAsReadMutationFailureCopyWith<MarkAsReadMutationFailure> get copyWith => _$MarkAsReadMutationFailureCopyWithImpl<MarkAsReadMutationFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkAsReadMutationFailure&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,noticeId,failure);
}

@override
String toString() {
    return 'NoticeMutationFailure.markAsRead(noticeId: $noticeId, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $MarkAsReadMutationFailureCopyWith<$Res> implements $NoticeMutationFailureCopyWith<$Res> {
  factory $MarkAsReadMutationFailureCopyWith(MarkAsReadMutationFailure value, $Res Function(MarkAsReadMutationFailure) _then) = _$MarkAsReadMutationFailureCopyWithImpl;
@override @useResult
$Res call({
 String noticeId, NoticeFailure failure
});


@override $NoticeFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$MarkAsReadMutationFailureCopyWithImpl<$Res>
    implements $MarkAsReadMutationFailureCopyWith<$Res> {
  _$MarkAsReadMutationFailureCopyWithImpl(this._self, this._then);

  final MarkAsReadMutationFailure _self;
  final $Res Function(MarkAsReadMutationFailure) _then;

/// Create a copy of NoticeMutationFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? noticeId = null,Object? failure = null,}) {
  return _then(MarkAsReadMutationFailure(
noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as NoticeFailure,
  ));
}

/// Create a copy of NoticeMutationFailure
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFailureCopyWith<$Res> get failure {
  
  return $NoticeFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class MarkAsUnreadMutationFailure implements NoticeMutationFailure {
  const MarkAsUnreadMutationFailure({required this.noticeId, required this.failure});
  

 final  String noticeId;
@override final  NoticeFailure failure;

/// Create a copy of NoticeMutationFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkAsUnreadMutationFailureCopyWith<MarkAsUnreadMutationFailure> get copyWith => _$MarkAsUnreadMutationFailureCopyWithImpl<MarkAsUnreadMutationFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkAsUnreadMutationFailure&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,noticeId,failure);
}

@override
String toString() {
    return 'NoticeMutationFailure.markAsUnread(noticeId: $noticeId, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $MarkAsUnreadMutationFailureCopyWith<$Res> implements $NoticeMutationFailureCopyWith<$Res> {
  factory $MarkAsUnreadMutationFailureCopyWith(MarkAsUnreadMutationFailure value, $Res Function(MarkAsUnreadMutationFailure) _then) = _$MarkAsUnreadMutationFailureCopyWithImpl;
@override @useResult
$Res call({
 String noticeId, NoticeFailure failure
});


@override $NoticeFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$MarkAsUnreadMutationFailureCopyWithImpl<$Res>
    implements $MarkAsUnreadMutationFailureCopyWith<$Res> {
  _$MarkAsUnreadMutationFailureCopyWithImpl(this._self, this._then);

  final MarkAsUnreadMutationFailure _self;
  final $Res Function(MarkAsUnreadMutationFailure) _then;

/// Create a copy of NoticeMutationFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? noticeId = null,Object? failure = null,}) {
  return _then(MarkAsUnreadMutationFailure(
noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as NoticeFailure,
  ));
}

/// Create a copy of NoticeMutationFailure
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFailureCopyWith<$Res> get failure {
  
  return $NoticeFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class MarkAllAsReadMutationFailure implements NoticeMutationFailure {
  const MarkAllAsReadMutationFailure({required this.failure});
  

@override final  NoticeFailure failure;

/// Create a copy of NoticeMutationFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkAllAsReadMutationFailureCopyWith<MarkAllAsReadMutationFailure> get copyWith => _$MarkAllAsReadMutationFailureCopyWithImpl<MarkAllAsReadMutationFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkAllAsReadMutationFailure&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'NoticeMutationFailure.markAllAsRead(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $MarkAllAsReadMutationFailureCopyWith<$Res> implements $NoticeMutationFailureCopyWith<$Res> {
  factory $MarkAllAsReadMutationFailureCopyWith(MarkAllAsReadMutationFailure value, $Res Function(MarkAllAsReadMutationFailure) _then) = _$MarkAllAsReadMutationFailureCopyWithImpl;
@override @useResult
$Res call({
 NoticeFailure failure
});


@override $NoticeFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$MarkAllAsReadMutationFailureCopyWithImpl<$Res>
    implements $MarkAllAsReadMutationFailureCopyWith<$Res> {
  _$MarkAllAsReadMutationFailureCopyWithImpl(this._self, this._then);

  final MarkAllAsReadMutationFailure _self;
  final $Res Function(MarkAllAsReadMutationFailure) _then;

/// Create a copy of NoticeMutationFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(MarkAllAsReadMutationFailure(
failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as NoticeFailure,
  ));
}

/// Create a copy of NoticeMutationFailure
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFailureCopyWith<$Res> get failure {
  
  return $NoticeFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class RefreshMutationFailure implements NoticeMutationFailure {
  const RefreshMutationFailure({required this.failure});
  

@override final  NoticeFailure failure;

/// Create a copy of NoticeMutationFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RefreshMutationFailureCopyWith<RefreshMutationFailure> get copyWith => _$RefreshMutationFailureCopyWithImpl<RefreshMutationFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RefreshMutationFailure&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'NoticeMutationFailure.refresh(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $RefreshMutationFailureCopyWith<$Res> implements $NoticeMutationFailureCopyWith<$Res> {
  factory $RefreshMutationFailureCopyWith(RefreshMutationFailure value, $Res Function(RefreshMutationFailure) _then) = _$RefreshMutationFailureCopyWithImpl;
@override @useResult
$Res call({
 NoticeFailure failure
});


@override $NoticeFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$RefreshMutationFailureCopyWithImpl<$Res>
    implements $RefreshMutationFailureCopyWith<$Res> {
  _$RefreshMutationFailureCopyWithImpl(this._self, this._then);

  final RefreshMutationFailure _self;
  final $Res Function(RefreshMutationFailure) _then;

/// Create a copy of NoticeMutationFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(RefreshMutationFailure(
failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as NoticeFailure,
  ));
}

/// Create a copy of NoticeMutationFailure
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFailureCopyWith<$Res> get failure {
  
  return $NoticeFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc
mixin _$NoticesUiState {

 NoticeFilter get filter; String? get expandedNoticeId; bool get isRefreshing; NoticeMutationFailure? get mutationFailure;
/// Create a copy of NoticesUiState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesUiStateCopyWith<NoticesUiState> get copyWith => _$NoticesUiStateCopyWithImpl<NoticesUiState>(this as NoticesUiState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticesUiState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesUiState&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&(identical(other.expandedNoticeId, _this.expandedNoticeId) || other.expandedNoticeId == _this.expandedNoticeId)&&(identical(other.isRefreshing, _this.isRefreshing) || other.isRefreshing == _this.isRefreshing)&&(identical(other.mutationFailure, _this.mutationFailure) || other.mutationFailure == _this.mutationFailure));
}


@override
int get hashCode {
  final _this = this as NoticesUiState;
  return Object.hash(runtimeType,_this.filter,_this.expandedNoticeId,_this.isRefreshing,_this.mutationFailure);
}

@override
String toString() {
  final _this = this as NoticesUiState;
  return 'NoticesUiState(filter: ${_this.filter}, expandedNoticeId: ${_this.expandedNoticeId}, isRefreshing: ${_this.isRefreshing}, mutationFailure: ${_this.mutationFailure})';
}


}

/// @nodoc
abstract mixin class $NoticesUiStateCopyWith<$Res>  {
  factory $NoticesUiStateCopyWith(NoticesUiState value, $Res Function(NoticesUiState) _then) = _$NoticesUiStateCopyWithImpl;
@useResult
$Res call({
 NoticeFilter filter, String? expandedNoticeId, bool isRefreshing, NoticeMutationFailure? mutationFailure
});


$NoticeMutationFailureCopyWith<$Res>? get mutationFailure;

}
/// @nodoc
class _$NoticesUiStateCopyWithImpl<$Res>
    implements $NoticesUiStateCopyWith<$Res> {
  _$NoticesUiStateCopyWithImpl(this._self, this._then);

  final NoticesUiState _self;
  final $Res Function(NoticesUiState) _then;

/// Create a copy of NoticesUiState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filter = null,Object? expandedNoticeId = freezed,Object? isRefreshing = null,Object? mutationFailure = freezed,}) {
  return _then(NoticesUiState(
filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedNoticeId: freezed == expandedNoticeId ? _self.expandedNoticeId : expandedNoticeId // ignore: cast_nullable_to_non_nullable
as String?,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,mutationFailure: freezed == mutationFailure ? _self.mutationFailure : mutationFailure // ignore: cast_nullable_to_non_nullable
as NoticeMutationFailure?,
  ));
}
/// Create a copy of NoticesUiState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeMutationFailureCopyWith<$Res>? get mutationFailure {
    if (_self.mutationFailure == null) {
    return null;
  }

  return $NoticeMutationFailureCopyWith<$Res>(_self.mutationFailure!, (value) {
    return _then(_self.copyWith(mutationFailure: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticesUiState].
extension NoticesUiStatePatterns on NoticesUiState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesUiState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticesUiState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesUiState value)  $default,){
final _that = this;
switch (_that) {
case _NoticesUiState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesUiState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticesUiState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NoticeFilter filter,  String? expandedNoticeId,  bool isRefreshing,  NoticeMutationFailure? mutationFailure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesUiState() when $default != null:
return $default(_that.filter,_that.expandedNoticeId,_that.isRefreshing,_that.mutationFailure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NoticeFilter filter,  String? expandedNoticeId,  bool isRefreshing,  NoticeMutationFailure? mutationFailure)  $default,) {final _that = this;
switch (_that) {
case _NoticesUiState():
return $default(_that.filter,_that.expandedNoticeId,_that.isRefreshing,_that.mutationFailure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NoticeFilter filter,  String? expandedNoticeId,  bool isRefreshing,  NoticeMutationFailure? mutationFailure)?  $default,) {final _that = this;
switch (_that) {
case _NoticesUiState() when $default != null:
return $default(_that.filter,_that.expandedNoticeId,_that.isRefreshing,_that.mutationFailure);case _:
  return null;

}
}

}

/// @nodoc


class _NoticesUiState implements NoticesUiState {
  const _NoticesUiState({this.filter = NoticeFilter.all, this.expandedNoticeId, this.isRefreshing = false, this.mutationFailure});
  

@override@JsonKey() final  NoticeFilter filter;
@override final  String? expandedNoticeId;
@override@JsonKey() final  bool isRefreshing;
@override final  NoticeMutationFailure? mutationFailure;

/// Create a copy of NoticesUiState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesUiStateCopyWith<_NoticesUiState> get copyWith => __$NoticesUiStateCopyWithImpl<_NoticesUiState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesUiState&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.expandedNoticeId, expandedNoticeId) || other.expandedNoticeId == expandedNoticeId)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.mutationFailure, mutationFailure) || other.mutationFailure == mutationFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,filter,expandedNoticeId,isRefreshing,mutationFailure);
}

@override
String toString() {
    return 'NoticesUiState(filter: $filter, expandedNoticeId: $expandedNoticeId, isRefreshing: $isRefreshing, mutationFailure: $mutationFailure)';
}


}

/// @nodoc
abstract mixin class _$NoticesUiStateCopyWith<$Res> implements $NoticesUiStateCopyWith<$Res> {
  factory _$NoticesUiStateCopyWith(_NoticesUiState value, $Res Function(_NoticesUiState) _then) = __$NoticesUiStateCopyWithImpl;
@override @useResult
$Res call({
 NoticeFilter filter, String? expandedNoticeId, bool isRefreshing, NoticeMutationFailure? mutationFailure
});


@override $NoticeMutationFailureCopyWith<$Res>? get mutationFailure;

}
/// @nodoc
class __$NoticesUiStateCopyWithImpl<$Res>
    implements _$NoticesUiStateCopyWith<$Res> {
  __$NoticesUiStateCopyWithImpl(this._self, this._then);

  final _NoticesUiState _self;
  final $Res Function(_NoticesUiState) _then;

/// Create a copy of NoticesUiState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filter = null,Object? expandedNoticeId = freezed,Object? isRefreshing = null,Object? mutationFailure = freezed,}) {
  return _then(_NoticesUiState(
filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedNoticeId: freezed == expandedNoticeId ? _self.expandedNoticeId : expandedNoticeId // ignore: cast_nullable_to_non_nullable
as String?,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,mutationFailure: freezed == mutationFailure ? _self.mutationFailure : mutationFailure // ignore: cast_nullable_to_non_nullable
as NoticeMutationFailure?,
  ));
}

/// Create a copy of NoticesUiState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeMutationFailureCopyWith<$Res>? get mutationFailure {
    if (_self.mutationFailure == null) {
    return null;
  }

  return $NoticeMutationFailureCopyWith<$Res>(_self.mutationFailure!, (value) {
    return _then(_self.copyWith(mutationFailure: value));
  });
}
}

// dart format on
