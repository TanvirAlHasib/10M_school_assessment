// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeActionFeedback {

 int get eventId;
/// Create a copy of NoticeActionFeedback
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeActionFeedbackCopyWith<NoticeActionFeedback> get copyWith => _$NoticeActionFeedbackCopyWithImpl<NoticeActionFeedback>(this as NoticeActionFeedback, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeActionFeedback;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeActionFeedback&&(identical(other.eventId, _this.eventId) || other.eventId == _this.eventId));
}


@override
int get hashCode {
  final _this = this as NoticeActionFeedback;
  return Object.hash(runtimeType,_this.eventId);
}

@override
String toString() {
  final _this = this as NoticeActionFeedback;
  return 'NoticeActionFeedback(eventId: ${_this.eventId})';
}


}

/// @nodoc
abstract mixin class $NoticeActionFeedbackCopyWith<$Res>  {
  factory $NoticeActionFeedbackCopyWith(NoticeActionFeedback value, $Res Function(NoticeActionFeedback) _then) = _$NoticeActionFeedbackCopyWithImpl;
@useResult
$Res call({
 int eventId
});




}
/// @nodoc
class _$NoticeActionFeedbackCopyWithImpl<$Res>
    implements $NoticeActionFeedbackCopyWith<$Res> {
  _$NoticeActionFeedbackCopyWithImpl(this._self, this._then);

  final NoticeActionFeedback _self;
  final $Res Function(NoticeActionFeedback) _then;

/// Create a copy of NoticeActionFeedback
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,}) {
  return _then(_self.copyWith(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeActionFeedback].
extension NoticeActionFeedbackPatterns on NoticeActionFeedback {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SaveReadFailedFeedback value)?  saveReadFailed,TResult Function( SaveUnreadFailedFeedback value)?  saveUnreadFailed,TResult Function( MarkAllFailedFeedback value)?  markAllFailed,TResult Function( SwipeCompletedFeedback value)?  swipeCompleted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SaveReadFailedFeedback() when saveReadFailed != null:
return saveReadFailed(_that);case SaveUnreadFailedFeedback() when saveUnreadFailed != null:
return saveUnreadFailed(_that);case MarkAllFailedFeedback() when markAllFailed != null:
return markAllFailed(_that);case SwipeCompletedFeedback() when swipeCompleted != null:
return swipeCompleted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SaveReadFailedFeedback value)  saveReadFailed,required TResult Function( SaveUnreadFailedFeedback value)  saveUnreadFailed,required TResult Function( MarkAllFailedFeedback value)  markAllFailed,required TResult Function( SwipeCompletedFeedback value)  swipeCompleted,}){
final _that = this;
switch (_that) {
case SaveReadFailedFeedback():
return saveReadFailed(_that);case SaveUnreadFailedFeedback():
return saveUnreadFailed(_that);case MarkAllFailedFeedback():
return markAllFailed(_that);case SwipeCompletedFeedback():
return swipeCompleted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SaveReadFailedFeedback value)?  saveReadFailed,TResult? Function( SaveUnreadFailedFeedback value)?  saveUnreadFailed,TResult? Function( MarkAllFailedFeedback value)?  markAllFailed,TResult? Function( SwipeCompletedFeedback value)?  swipeCompleted,}){
final _that = this;
switch (_that) {
case SaveReadFailedFeedback() when saveReadFailed != null:
return saveReadFailed(_that);case SaveUnreadFailedFeedback() when saveUnreadFailed != null:
return saveUnreadFailed(_that);case MarkAllFailedFeedback() when markAllFailed != null:
return markAllFailed(_that);case SwipeCompletedFeedback() when swipeCompleted != null:
return swipeCompleted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int eventId,  String noticeId)?  saveReadFailed,TResult Function( int eventId,  String noticeId)?  saveUnreadFailed,TResult Function( int eventId)?  markAllFailed,TResult Function( int eventId,  String noticeId,  bool markedAsRead)?  swipeCompleted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SaveReadFailedFeedback() when saveReadFailed != null:
return saveReadFailed(_that.eventId,_that.noticeId);case SaveUnreadFailedFeedback() when saveUnreadFailed != null:
return saveUnreadFailed(_that.eventId,_that.noticeId);case MarkAllFailedFeedback() when markAllFailed != null:
return markAllFailed(_that.eventId);case SwipeCompletedFeedback() when swipeCompleted != null:
return swipeCompleted(_that.eventId,_that.noticeId,_that.markedAsRead);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int eventId,  String noticeId)  saveReadFailed,required TResult Function( int eventId,  String noticeId)  saveUnreadFailed,required TResult Function( int eventId)  markAllFailed,required TResult Function( int eventId,  String noticeId,  bool markedAsRead)  swipeCompleted,}) {final _that = this;
switch (_that) {
case SaveReadFailedFeedback():
return saveReadFailed(_that.eventId,_that.noticeId);case SaveUnreadFailedFeedback():
return saveUnreadFailed(_that.eventId,_that.noticeId);case MarkAllFailedFeedback():
return markAllFailed(_that.eventId);case SwipeCompletedFeedback():
return swipeCompleted(_that.eventId,_that.noticeId,_that.markedAsRead);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int eventId,  String noticeId)?  saveReadFailed,TResult? Function( int eventId,  String noticeId)?  saveUnreadFailed,TResult? Function( int eventId)?  markAllFailed,TResult? Function( int eventId,  String noticeId,  bool markedAsRead)?  swipeCompleted,}) {final _that = this;
switch (_that) {
case SaveReadFailedFeedback() when saveReadFailed != null:
return saveReadFailed(_that.eventId,_that.noticeId);case SaveUnreadFailedFeedback() when saveUnreadFailed != null:
return saveUnreadFailed(_that.eventId,_that.noticeId);case MarkAllFailedFeedback() when markAllFailed != null:
return markAllFailed(_that.eventId);case SwipeCompletedFeedback() when swipeCompleted != null:
return swipeCompleted(_that.eventId,_that.noticeId,_that.markedAsRead);case _:
  return null;

}
}

}

/// @nodoc


class SaveReadFailedFeedback implements NoticeActionFeedback {
  const SaveReadFailedFeedback({required this.eventId, required this.noticeId});
  

@override final  int eventId;
 final  String noticeId;

/// Create a copy of NoticeActionFeedback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveReadFailedFeedbackCopyWith<SaveReadFailedFeedback> get copyWith => _$SaveReadFailedFeedbackCopyWithImpl<SaveReadFailedFeedback>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveReadFailedFeedback&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,eventId,noticeId);
}

@override
String toString() {
    return 'NoticeActionFeedback.saveReadFailed(eventId: $eventId, noticeId: $noticeId)';
}


}

/// @nodoc
abstract mixin class $SaveReadFailedFeedbackCopyWith<$Res> implements $NoticeActionFeedbackCopyWith<$Res> {
  factory $SaveReadFailedFeedbackCopyWith(SaveReadFailedFeedback value, $Res Function(SaveReadFailedFeedback) _then) = _$SaveReadFailedFeedbackCopyWithImpl;
@override @useResult
$Res call({
 int eventId, String noticeId
});




}
/// @nodoc
class _$SaveReadFailedFeedbackCopyWithImpl<$Res>
    implements $SaveReadFailedFeedbackCopyWith<$Res> {
  _$SaveReadFailedFeedbackCopyWithImpl(this._self, this._then);

  final SaveReadFailedFeedback _self;
  final $Res Function(SaveReadFailedFeedback) _then;

/// Create a copy of NoticeActionFeedback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? noticeId = null,}) {
  return _then(SaveReadFailedFeedback(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SaveUnreadFailedFeedback implements NoticeActionFeedback {
  const SaveUnreadFailedFeedback({required this.eventId, required this.noticeId});
  

@override final  int eventId;
 final  String noticeId;

/// Create a copy of NoticeActionFeedback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveUnreadFailedFeedbackCopyWith<SaveUnreadFailedFeedback> get copyWith => _$SaveUnreadFailedFeedbackCopyWithImpl<SaveUnreadFailedFeedback>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveUnreadFailedFeedback&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,eventId,noticeId);
}

@override
String toString() {
    return 'NoticeActionFeedback.saveUnreadFailed(eventId: $eventId, noticeId: $noticeId)';
}


}

/// @nodoc
abstract mixin class $SaveUnreadFailedFeedbackCopyWith<$Res> implements $NoticeActionFeedbackCopyWith<$Res> {
  factory $SaveUnreadFailedFeedbackCopyWith(SaveUnreadFailedFeedback value, $Res Function(SaveUnreadFailedFeedback) _then) = _$SaveUnreadFailedFeedbackCopyWithImpl;
@override @useResult
$Res call({
 int eventId, String noticeId
});




}
/// @nodoc
class _$SaveUnreadFailedFeedbackCopyWithImpl<$Res>
    implements $SaveUnreadFailedFeedbackCopyWith<$Res> {
  _$SaveUnreadFailedFeedbackCopyWithImpl(this._self, this._then);

  final SaveUnreadFailedFeedback _self;
  final $Res Function(SaveUnreadFailedFeedback) _then;

/// Create a copy of NoticeActionFeedback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? noticeId = null,}) {
  return _then(SaveUnreadFailedFeedback(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarkAllFailedFeedback implements NoticeActionFeedback {
  const MarkAllFailedFeedback({required this.eventId});
  

@override final  int eventId;

/// Create a copy of NoticeActionFeedback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkAllFailedFeedbackCopyWith<MarkAllFailedFeedback> get copyWith => _$MarkAllFailedFeedbackCopyWithImpl<MarkAllFailedFeedback>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkAllFailedFeedback&&(identical(other.eventId, eventId) || other.eventId == eventId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,eventId);
}

@override
String toString() {
    return 'NoticeActionFeedback.markAllFailed(eventId: $eventId)';
}


}

/// @nodoc
abstract mixin class $MarkAllFailedFeedbackCopyWith<$Res> implements $NoticeActionFeedbackCopyWith<$Res> {
  factory $MarkAllFailedFeedbackCopyWith(MarkAllFailedFeedback value, $Res Function(MarkAllFailedFeedback) _then) = _$MarkAllFailedFeedbackCopyWithImpl;
@override @useResult
$Res call({
 int eventId
});




}
/// @nodoc
class _$MarkAllFailedFeedbackCopyWithImpl<$Res>
    implements $MarkAllFailedFeedbackCopyWith<$Res> {
  _$MarkAllFailedFeedbackCopyWithImpl(this._self, this._then);

  final MarkAllFailedFeedback _self;
  final $Res Function(MarkAllFailedFeedback) _then;

/// Create a copy of NoticeActionFeedback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,}) {
  return _then(MarkAllFailedFeedback(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class SwipeCompletedFeedback implements NoticeActionFeedback {
  const SwipeCompletedFeedback({required this.eventId, required this.noticeId, required this.markedAsRead});
  

@override final  int eventId;
 final  String noticeId;
 final  bool markedAsRead;

/// Create a copy of NoticeActionFeedback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SwipeCompletedFeedbackCopyWith<SwipeCompletedFeedback> get copyWith => _$SwipeCompletedFeedbackCopyWithImpl<SwipeCompletedFeedback>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SwipeCompletedFeedback&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId)&&(identical(other.markedAsRead, markedAsRead) || other.markedAsRead == markedAsRead));
}


@override
int get hashCode {
    return Object.hash(runtimeType,eventId,noticeId,markedAsRead);
}

@override
String toString() {
    return 'NoticeActionFeedback.swipeCompleted(eventId: $eventId, noticeId: $noticeId, markedAsRead: $markedAsRead)';
}


}

/// @nodoc
abstract mixin class $SwipeCompletedFeedbackCopyWith<$Res> implements $NoticeActionFeedbackCopyWith<$Res> {
  factory $SwipeCompletedFeedbackCopyWith(SwipeCompletedFeedback value, $Res Function(SwipeCompletedFeedback) _then) = _$SwipeCompletedFeedbackCopyWithImpl;
@override @useResult
$Res call({
 int eventId, String noticeId, bool markedAsRead
});




}
/// @nodoc
class _$SwipeCompletedFeedbackCopyWithImpl<$Res>
    implements $SwipeCompletedFeedbackCopyWith<$Res> {
  _$SwipeCompletedFeedbackCopyWithImpl(this._self, this._then);

  final SwipeCompletedFeedback _self;
  final $Res Function(SwipeCompletedFeedback) _then;

/// Create a copy of NoticeActionFeedback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? noticeId = null,Object? markedAsRead = null,}) {
  return _then(SwipeCompletedFeedback(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as int,noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,markedAsRead: null == markedAsRead ? _self.markedAsRead : markedAsRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$NoticesViewState {

 List<Notice> get notices; NoticeFilter get activeFilter; Set<String> get expandedIds; Set<String> get savingIds; bool get isMarkingAllRead; NoticeActionFeedback? get feedback;
/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesViewStateCopyWith<NoticesViewState> get copyWith => _$NoticesViewStateCopyWithImpl<NoticesViewState>(this as NoticesViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticesViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesViewState&&const DeepCollectionEquality().equals(other.notices, _this.notices)&&(identical(other.activeFilter, _this.activeFilter) || other.activeFilter == _this.activeFilter)&&const DeepCollectionEquality().equals(other.expandedIds, _this.expandedIds)&&const DeepCollectionEquality().equals(other.savingIds, _this.savingIds)&&(identical(other.isMarkingAllRead, _this.isMarkingAllRead) || other.isMarkingAllRead == _this.isMarkingAllRead)&&(identical(other.feedback, _this.feedback) || other.feedback == _this.feedback));
}


@override
int get hashCode {
  final _this = this as NoticesViewState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.notices),_this.activeFilter,const DeepCollectionEquality().hash(_this.expandedIds),const DeepCollectionEquality().hash(_this.savingIds),_this.isMarkingAllRead,_this.feedback);
}

@override
String toString() {
  final _this = this as NoticesViewState;
  return 'NoticesViewState(notices: ${_this.notices}, activeFilter: ${_this.activeFilter}, expandedIds: ${_this.expandedIds}, savingIds: ${_this.savingIds}, isMarkingAllRead: ${_this.isMarkingAllRead}, feedback: ${_this.feedback})';
}


}

/// @nodoc
abstract mixin class $NoticesViewStateCopyWith<$Res>  {
  factory $NoticesViewStateCopyWith(NoticesViewState value, $Res Function(NoticesViewState) _then) = _$NoticesViewStateCopyWithImpl;
@useResult
$Res call({
 List<Notice> notices, NoticeFilter activeFilter, Set<String> expandedIds, Set<String> savingIds, bool isMarkingAllRead, NoticeActionFeedback? feedback
});


$NoticeActionFeedbackCopyWith<$Res>? get feedback;

}
/// @nodoc
class _$NoticesViewStateCopyWithImpl<$Res>
    implements $NoticesViewStateCopyWith<$Res> {
  _$NoticesViewStateCopyWithImpl(this._self, this._then);

  final NoticesViewState _self;
  final $Res Function(NoticesViewState) _then;

/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? activeFilter = null,Object? expandedIds = null,Object? savingIds = null,Object? isMarkingAllRead = null,Object? feedback = freezed,}) {
  return _then(NoticesViewState(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,activeFilter: null == activeFilter ? _self.activeFilter : activeFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedIds: null == expandedIds ? _self.expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,savingIds: null == savingIds ? _self.savingIds : savingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as NoticeActionFeedback?,
  ));
}
/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeActionFeedbackCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $NoticeActionFeedbackCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticesViewState].
extension NoticesViewStatePatterns on NoticesViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticesViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesViewState value)  $default,){
final _that = this;
switch (_that) {
case _NoticesViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesViewState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticesViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeFilter activeFilter,  Set<String> expandedIds,  Set<String> savingIds,  bool isMarkingAllRead,  NoticeActionFeedback? feedback)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesViewState() when $default != null:
return $default(_that.notices,_that.activeFilter,_that.expandedIds,_that.savingIds,_that.isMarkingAllRead,_that.feedback);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeFilter activeFilter,  Set<String> expandedIds,  Set<String> savingIds,  bool isMarkingAllRead,  NoticeActionFeedback? feedback)  $default,) {final _that = this;
switch (_that) {
case _NoticesViewState():
return $default(_that.notices,_that.activeFilter,_that.expandedIds,_that.savingIds,_that.isMarkingAllRead,_that.feedback);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Notice> notices,  NoticeFilter activeFilter,  Set<String> expandedIds,  Set<String> savingIds,  bool isMarkingAllRead,  NoticeActionFeedback? feedback)?  $default,) {final _that = this;
switch (_that) {
case _NoticesViewState() when $default != null:
return $default(_that.notices,_that.activeFilter,_that.expandedIds,_that.savingIds,_that.isMarkingAllRead,_that.feedback);case _:
  return null;

}
}

}

/// @nodoc


class _NoticesViewState extends NoticesViewState {
  const _NoticesViewState({required  List<Notice> notices, this.activeFilter = NoticeFilter.all,  Set<String> expandedIds = const <String>{},  Set<String> savingIds = const <String>{}, this.isMarkingAllRead = false, this.feedback}): _notices = notices,_expandedIds = expandedIds,_savingIds = savingIds,super._();
  

 final  List<Notice> _notices;
@override List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

@override@JsonKey() final  NoticeFilter activeFilter;
 final  Set<String> _expandedIds;
@override@JsonKey() Set<String> get expandedIds {
  if (_expandedIds is EqualUnmodifiableSetView) return _expandedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_expandedIds);
}

 final  Set<String> _savingIds;
@override@JsonKey() Set<String> get savingIds {
  if (_savingIds is EqualUnmodifiableSetView) return _savingIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_savingIds);
}

@override@JsonKey() final  bool isMarkingAllRead;
@override final  NoticeActionFeedback? feedback;

/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesViewStateCopyWith<_NoticesViewState> get copyWith => __$NoticesViewStateCopyWithImpl<_NoticesViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesViewState&&const DeepCollectionEquality().equals(other.notices, _notices)&&(identical(other.activeFilter, activeFilter) || other.activeFilter == activeFilter)&&const DeepCollectionEquality().equals(other.expandedIds, _expandedIds)&&const DeepCollectionEquality().equals(other.savingIds, _savingIds)&&(identical(other.isMarkingAllRead, isMarkingAllRead) || other.isMarkingAllRead == isMarkingAllRead)&&(identical(other.feedback, feedback) || other.feedback == feedback));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_notices),activeFilter,const DeepCollectionEquality().hash(_expandedIds),const DeepCollectionEquality().hash(_savingIds),isMarkingAllRead,feedback);
}

@override
String toString() {
    return 'NoticesViewState(notices: $notices, activeFilter: $activeFilter, expandedIds: $expandedIds, savingIds: $savingIds, isMarkingAllRead: $isMarkingAllRead, feedback: $feedback)';
}


}

/// @nodoc
abstract mixin class _$NoticesViewStateCopyWith<$Res> implements $NoticesViewStateCopyWith<$Res> {
  factory _$NoticesViewStateCopyWith(_NoticesViewState value, $Res Function(_NoticesViewState) _then) = __$NoticesViewStateCopyWithImpl;
@override @useResult
$Res call({
 List<Notice> notices, NoticeFilter activeFilter, Set<String> expandedIds, Set<String> savingIds, bool isMarkingAllRead, NoticeActionFeedback? feedback
});


@override $NoticeActionFeedbackCopyWith<$Res>? get feedback;

}
/// @nodoc
class __$NoticesViewStateCopyWithImpl<$Res>
    implements _$NoticesViewStateCopyWith<$Res> {
  __$NoticesViewStateCopyWithImpl(this._self, this._then);

  final _NoticesViewState _self;
  final $Res Function(_NoticesViewState) _then;

/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? activeFilter = null,Object? expandedIds = null,Object? savingIds = null,Object? isMarkingAllRead = null,Object? feedback = freezed,}) {
  return _then(_NoticesViewState(
notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,activeFilter: null == activeFilter ? _self.activeFilter : activeFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedIds: null == expandedIds ? _self._expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,savingIds: null == savingIds ? _self._savingIds : savingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAllRead: null == isMarkingAllRead ? _self.isMarkingAllRead : isMarkingAllRead // ignore: cast_nullable_to_non_nullable
as bool,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as NoticeActionFeedback?,
  ));
}

/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeActionFeedbackCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $NoticeActionFeedbackCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}
}

// dart format on
