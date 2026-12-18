// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookingEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BookingEvent()';
}


}

/// @nodoc
class $BookingEventCopyWith<$Res>  {
$BookingEventCopyWith(BookingEvent _, $Res Function(BookingEvent) __);
}


/// Adds pattern-matching-related methods to [BookingEvent].
extension BookingEventPatterns on BookingEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _SearchQueryChanged value)?  searchQueryChanged,TResult Function( _AvailableOnlyToggled value)?  availableOnlyToggled,TResult Function( _SearchTriggered value)?  searchTriggered,TResult Function( _BookSlotRequested value)?  bookSlotRequested,TResult Function( _SlotUpdated value)?  slotUpdated,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _SearchQueryChanged() when searchQueryChanged != null:
return searchQueryChanged(_that);case _AvailableOnlyToggled() when availableOnlyToggled != null:
return availableOnlyToggled(_that);case _SearchTriggered() when searchTriggered != null:
return searchTriggered(_that);case _BookSlotRequested() when bookSlotRequested != null:
return bookSlotRequested(_that);case _SlotUpdated() when slotUpdated != null:
return slotUpdated(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _SearchQueryChanged value)  searchQueryChanged,required TResult Function( _AvailableOnlyToggled value)  availableOnlyToggled,required TResult Function( _SearchTriggered value)  searchTriggered,required TResult Function( _BookSlotRequested value)  bookSlotRequested,required TResult Function( _SlotUpdated value)  slotUpdated,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _SearchQueryChanged():
return searchQueryChanged(_that);case _AvailableOnlyToggled():
return availableOnlyToggled(_that);case _SearchTriggered():
return searchTriggered(_that);case _BookSlotRequested():
return bookSlotRequested(_that);case _SlotUpdated():
return slotUpdated(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _SearchQueryChanged value)?  searchQueryChanged,TResult? Function( _AvailableOnlyToggled value)?  availableOnlyToggled,TResult? Function( _SearchTriggered value)?  searchTriggered,TResult? Function( _BookSlotRequested value)?  bookSlotRequested,TResult? Function( _SlotUpdated value)?  slotUpdated,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _SearchQueryChanged() when searchQueryChanged != null:
return searchQueryChanged(_that);case _AvailableOnlyToggled() when availableOnlyToggled != null:
return availableOnlyToggled(_that);case _SearchTriggered() when searchTriggered != null:
return searchTriggered(_that);case _BookSlotRequested() when bookSlotRequested != null:
return bookSlotRequested(_that);case _SlotUpdated() when slotUpdated != null:
return slotUpdated(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String query)?  searchQueryChanged,TResult Function( bool availableOnly)?  availableOnlyToggled,TResult Function( String query,  bool availableOnly)?  searchTriggered,TResult Function( String doctorId)?  bookSlotRequested,TResult Function( SlotUpdate update)?  slotUpdated,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _SearchQueryChanged() when searchQueryChanged != null:
return searchQueryChanged(_that.query);case _AvailableOnlyToggled() when availableOnlyToggled != null:
return availableOnlyToggled(_that.availableOnly);case _SearchTriggered() when searchTriggered != null:
return searchTriggered(_that.query,_that.availableOnly);case _BookSlotRequested() when bookSlotRequested != null:
return bookSlotRequested(_that.doctorId);case _SlotUpdated() when slotUpdated != null:
return slotUpdated(_that.update);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String query)  searchQueryChanged,required TResult Function( bool availableOnly)  availableOnlyToggled,required TResult Function( String query,  bool availableOnly)  searchTriggered,required TResult Function( String doctorId)  bookSlotRequested,required TResult Function( SlotUpdate update)  slotUpdated,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _SearchQueryChanged():
return searchQueryChanged(_that.query);case _AvailableOnlyToggled():
return availableOnlyToggled(_that.availableOnly);case _SearchTriggered():
return searchTriggered(_that.query,_that.availableOnly);case _BookSlotRequested():
return bookSlotRequested(_that.doctorId);case _SlotUpdated():
return slotUpdated(_that.update);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String query)?  searchQueryChanged,TResult? Function( bool availableOnly)?  availableOnlyToggled,TResult? Function( String query,  bool availableOnly)?  searchTriggered,TResult? Function( String doctorId)?  bookSlotRequested,TResult? Function( SlotUpdate update)?  slotUpdated,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _SearchQueryChanged() when searchQueryChanged != null:
return searchQueryChanged(_that.query);case _AvailableOnlyToggled() when availableOnlyToggled != null:
return availableOnlyToggled(_that.availableOnly);case _SearchTriggered() when searchTriggered != null:
return searchTriggered(_that.query,_that.availableOnly);case _BookSlotRequested() when bookSlotRequested != null:
return bookSlotRequested(_that.doctorId);case _SlotUpdated() when slotUpdated != null:
return slotUpdated(_that.update);case _:
  return null;

}
}

}

/// @nodoc


class _Started implements BookingEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BookingEvent.started()';
}


}




/// @nodoc


class _SearchQueryChanged implements BookingEvent {
  const _SearchQueryChanged(this.query);
  

 final  String query;

/// Create a copy of BookingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchQueryChangedCopyWith<_SearchQueryChanged> get copyWith => __$SearchQueryChangedCopyWithImpl<_SearchQueryChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchQueryChanged&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query);
}

@override
String toString() {
    return 'BookingEvent.searchQueryChanged(query: $query)';
}


}

/// @nodoc
abstract mixin class _$SearchQueryChangedCopyWith<$Res> implements $BookingEventCopyWith<$Res> {
  factory _$SearchQueryChangedCopyWith(_SearchQueryChanged value, $Res Function(_SearchQueryChanged) _then) = __$SearchQueryChangedCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class __$SearchQueryChangedCopyWithImpl<$Res>
    implements _$SearchQueryChangedCopyWith<$Res> {
  __$SearchQueryChangedCopyWithImpl(this._self, this._then);

  final _SearchQueryChanged _self;
  final $Res Function(_SearchQueryChanged) _then;

/// Create a copy of BookingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(_SearchQueryChanged(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _AvailableOnlyToggled implements BookingEvent {
  const _AvailableOnlyToggled(this.availableOnly);
  

 final  bool availableOnly;

/// Create a copy of BookingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AvailableOnlyToggledCopyWith<_AvailableOnlyToggled> get copyWith => __$AvailableOnlyToggledCopyWithImpl<_AvailableOnlyToggled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AvailableOnlyToggled&&(identical(other.availableOnly, availableOnly) || other.availableOnly == availableOnly));
}


@override
int get hashCode {
    return Object.hash(runtimeType,availableOnly);
}

@override
String toString() {
    return 'BookingEvent.availableOnlyToggled(availableOnly: $availableOnly)';
}


}

/// @nodoc
abstract mixin class _$AvailableOnlyToggledCopyWith<$Res> implements $BookingEventCopyWith<$Res> {
  factory _$AvailableOnlyToggledCopyWith(_AvailableOnlyToggled value, $Res Function(_AvailableOnlyToggled) _then) = __$AvailableOnlyToggledCopyWithImpl;
@useResult
$Res call({
 bool availableOnly
});




}
/// @nodoc
class __$AvailableOnlyToggledCopyWithImpl<$Res>
    implements _$AvailableOnlyToggledCopyWith<$Res> {
  __$AvailableOnlyToggledCopyWithImpl(this._self, this._then);

  final _AvailableOnlyToggled _self;
  final $Res Function(_AvailableOnlyToggled) _then;

/// Create a copy of BookingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? availableOnly = null,}) {
  return _then(_AvailableOnlyToggled(
null == availableOnly ? _self.availableOnly : availableOnly // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _SearchTriggered implements BookingEvent {
  const _SearchTriggered({required this.query, required this.availableOnly});
  

 final  String query;
 final  bool availableOnly;

/// Create a copy of BookingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchTriggeredCopyWith<_SearchTriggered> get copyWith => __$SearchTriggeredCopyWithImpl<_SearchTriggered>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchTriggered&&(identical(other.query, query) || other.query == query)&&(identical(other.availableOnly, availableOnly) || other.availableOnly == availableOnly));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,availableOnly);
}

@override
String toString() {
    return 'BookingEvent.searchTriggered(query: $query, availableOnly: $availableOnly)';
}


}

/// @nodoc
abstract mixin class _$SearchTriggeredCopyWith<$Res> implements $BookingEventCopyWith<$Res> {
  factory _$SearchTriggeredCopyWith(_SearchTriggered value, $Res Function(_SearchTriggered) _then) = __$SearchTriggeredCopyWithImpl;
@useResult
$Res call({
 String query, bool availableOnly
});




}
/// @nodoc
class __$SearchTriggeredCopyWithImpl<$Res>
    implements _$SearchTriggeredCopyWith<$Res> {
  __$SearchTriggeredCopyWithImpl(this._self, this._then);

  final _SearchTriggered _self;
  final $Res Function(_SearchTriggered) _then;

/// Create a copy of BookingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,Object? availableOnly = null,}) {
  return _then(_SearchTriggered(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,availableOnly: null == availableOnly ? _self.availableOnly : availableOnly // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _BookSlotRequested implements BookingEvent {
  const _BookSlotRequested(this.doctorId);
  

 final  String doctorId;

/// Create a copy of BookingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookSlotRequestedCopyWith<_BookSlotRequested> get copyWith => __$BookSlotRequestedCopyWithImpl<_BookSlotRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookSlotRequested&&(identical(other.doctorId, doctorId) || other.doctorId == doctorId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,doctorId);
}

@override
String toString() {
    return 'BookingEvent.bookSlotRequested(doctorId: $doctorId)';
}


}

/// @nodoc
abstract mixin class _$BookSlotRequestedCopyWith<$Res> implements $BookingEventCopyWith<$Res> {
  factory _$BookSlotRequestedCopyWith(_BookSlotRequested value, $Res Function(_BookSlotRequested) _then) = __$BookSlotRequestedCopyWithImpl;
@useResult
$Res call({
 String doctorId
});




}
/// @nodoc
class __$BookSlotRequestedCopyWithImpl<$Res>
    implements _$BookSlotRequestedCopyWith<$Res> {
  __$BookSlotRequestedCopyWithImpl(this._self, this._then);

  final _BookSlotRequested _self;
  final $Res Function(_BookSlotRequested) _then;

/// Create a copy of BookingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? doctorId = null,}) {
  return _then(_BookSlotRequested(
null == doctorId ? _self.doctorId : doctorId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SlotUpdated implements BookingEvent {
  const _SlotUpdated(this.update);
  

 final  SlotUpdate update;

/// Create a copy of BookingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SlotUpdatedCopyWith<_SlotUpdated> get copyWith => __$SlotUpdatedCopyWithImpl<_SlotUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SlotUpdated&&(identical(other.update, update) || other.update == update));
}


@override
int get hashCode {
    return Object.hash(runtimeType,update);
}

@override
String toString() {
    return 'BookingEvent.slotUpdated(update: $update)';
}


}

/// @nodoc
abstract mixin class _$SlotUpdatedCopyWith<$Res> implements $BookingEventCopyWith<$Res> {
  factory _$SlotUpdatedCopyWith(_SlotUpdated value, $Res Function(_SlotUpdated) _then) = __$SlotUpdatedCopyWithImpl;
@useResult
$Res call({
 SlotUpdate update
});




}
/// @nodoc
class __$SlotUpdatedCopyWithImpl<$Res>
    implements _$SlotUpdatedCopyWith<$Res> {
  __$SlotUpdatedCopyWithImpl(this._self, this._then);

  final _SlotUpdated _self;
  final $Res Function(_SlotUpdated) _then;

/// Create a copy of BookingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? update = null,}) {
  return _then(_SlotUpdated(
null == update ? _self.update : update // ignore: cast_nullable_to_non_nullable
as SlotUpdate,
  ));
}


}

/// @nodoc
mixin _$BookingFailure {

 String get doctorId; String get message; int get nonce;
/// Create a copy of BookingFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingFailureCopyWith<BookingFailure> get copyWith => _$BookingFailureCopyWithImpl<BookingFailure>(this as BookingFailure, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookingFailure;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingFailure&&(identical(other.doctorId, _this.doctorId) || other.doctorId == _this.doctorId)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.nonce, _this.nonce) || other.nonce == _this.nonce));
}


@override
int get hashCode {
  final _this = this as BookingFailure;
  return Object.hash(runtimeType,_this.doctorId,_this.message,_this.nonce);
}

@override
String toString() {
  final _this = this as BookingFailure;
  return 'BookingFailure(doctorId: ${_this.doctorId}, message: ${_this.message}, nonce: ${_this.nonce})';
}


}

/// @nodoc
abstract mixin class $BookingFailureCopyWith<$Res>  {
  factory $BookingFailureCopyWith(BookingFailure value, $Res Function(BookingFailure) _then) = _$BookingFailureCopyWithImpl;
@useResult
$Res call({
 String doctorId, String message, int nonce
});




}
/// @nodoc
class _$BookingFailureCopyWithImpl<$Res>
    implements $BookingFailureCopyWith<$Res> {
  _$BookingFailureCopyWithImpl(this._self, this._then);

  final BookingFailure _self;
  final $Res Function(BookingFailure) _then;

/// Create a copy of BookingFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? doctorId = null,Object? message = null,Object? nonce = null,}) {
  return _then(BookingFailure(
doctorId: null == doctorId ? _self.doctorId : doctorId // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,nonce: null == nonce ? _self.nonce : nonce // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingFailure].
extension BookingFailurePatterns on BookingFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingFailure value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingFailure() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingFailure value)  $default,){
final _that = this;
switch (_that) {
case _BookingFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingFailure value)?  $default,){
final _that = this;
switch (_that) {
case _BookingFailure() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String doctorId,  String message,  int nonce)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingFailure() when $default != null:
return $default(_that.doctorId,_that.message,_that.nonce);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String doctorId,  String message,  int nonce)  $default,) {final _that = this;
switch (_that) {
case _BookingFailure():
return $default(_that.doctorId,_that.message,_that.nonce);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String doctorId,  String message,  int nonce)?  $default,) {final _that = this;
switch (_that) {
case _BookingFailure() when $default != null:
return $default(_that.doctorId,_that.message,_that.nonce);case _:
  return null;

}
}

}

/// @nodoc


class _BookingFailure implements BookingFailure {
  const _BookingFailure({required this.doctorId, required this.message, required this.nonce});
  

@override final  String doctorId;
@override final  String message;
@override final  int nonce;

/// Create a copy of BookingFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingFailureCopyWith<_BookingFailure> get copyWith => __$BookingFailureCopyWithImpl<_BookingFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingFailure&&(identical(other.doctorId, doctorId) || other.doctorId == doctorId)&&(identical(other.message, message) || other.message == message)&&(identical(other.nonce, nonce) || other.nonce == nonce));
}


@override
int get hashCode {
    return Object.hash(runtimeType,doctorId,message,nonce);
}

@override
String toString() {
    return 'BookingFailure(doctorId: $doctorId, message: $message, nonce: $nonce)';
}


}

/// @nodoc
abstract mixin class _$BookingFailureCopyWith<$Res> implements $BookingFailureCopyWith<$Res> {
  factory _$BookingFailureCopyWith(_BookingFailure value, $Res Function(_BookingFailure) _then) = __$BookingFailureCopyWithImpl;
@override @useResult
$Res call({
 String doctorId, String message, int nonce
});




}
/// @nodoc
class __$BookingFailureCopyWithImpl<$Res>
    implements _$BookingFailureCopyWith<$Res> {
  __$BookingFailureCopyWithImpl(this._self, this._then);

  final _BookingFailure _self;
  final $Res Function(_BookingFailure) _then;

/// Create a copy of BookingFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? doctorId = null,Object? message = null,Object? nonce = null,}) {
  return _then(_BookingFailure(
doctorId: null == doctorId ? _self.doctorId : doctorId // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,nonce: null == nonce ? _self.nonce : nonce // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$BookingState {

 String get query; bool get availableOnly; List<Doctor> get doctors; bool get isLoading; bool get isRefreshing; BookingFailure? get lastBookingFailure; String? get searchError;
/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingStateCopyWith<BookingState> get copyWith => _$BookingStateCopyWithImpl<BookingState>(this as BookingState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookingState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingState&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.availableOnly, _this.availableOnly) || other.availableOnly == _this.availableOnly)&&const DeepCollectionEquality().equals(other.doctors, _this.doctors)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.isRefreshing, _this.isRefreshing) || other.isRefreshing == _this.isRefreshing)&&(identical(other.lastBookingFailure, _this.lastBookingFailure) || other.lastBookingFailure == _this.lastBookingFailure)&&(identical(other.searchError, _this.searchError) || other.searchError == _this.searchError));
}


@override
int get hashCode {
  final _this = this as BookingState;
  return Object.hash(runtimeType,_this.query,_this.availableOnly,const DeepCollectionEquality().hash(_this.doctors),_this.isLoading,_this.isRefreshing,_this.lastBookingFailure,_this.searchError);
}

@override
String toString() {
  final _this = this as BookingState;
  return 'BookingState(query: ${_this.query}, availableOnly: ${_this.availableOnly}, doctors: ${_this.doctors}, isLoading: ${_this.isLoading}, isRefreshing: ${_this.isRefreshing}, lastBookingFailure: ${_this.lastBookingFailure}, searchError: ${_this.searchError})';
}


}

/// @nodoc
abstract mixin class $BookingStateCopyWith<$Res>  {
  factory $BookingStateCopyWith(BookingState value, $Res Function(BookingState) _then) = _$BookingStateCopyWithImpl;
@useResult
$Res call({
 String query, bool availableOnly, List<Doctor> doctors, bool isLoading, bool isRefreshing, BookingFailure? lastBookingFailure, String? searchError
});


$BookingFailureCopyWith<$Res>? get lastBookingFailure;

}
/// @nodoc
class _$BookingStateCopyWithImpl<$Res>
    implements $BookingStateCopyWith<$Res> {
  _$BookingStateCopyWithImpl(this._self, this._then);

  final BookingState _self;
  final $Res Function(BookingState) _then;

/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,Object? availableOnly = null,Object? doctors = null,Object? isLoading = null,Object? isRefreshing = null,Object? lastBookingFailure = freezed,Object? searchError = freezed,}) {
  return _then(BookingState(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,availableOnly: null == availableOnly ? _self.availableOnly : availableOnly // ignore: cast_nullable_to_non_nullable
as bool,doctors: null == doctors ? _self.doctors : doctors // ignore: cast_nullable_to_non_nullable
as List<Doctor>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,lastBookingFailure: freezed == lastBookingFailure ? _self.lastBookingFailure : lastBookingFailure // ignore: cast_nullable_to_non_nullable
as BookingFailure?,searchError: freezed == searchError ? _self.searchError : searchError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingFailureCopyWith<$Res>? get lastBookingFailure {
    if (_self.lastBookingFailure == null) {
    return null;
  }

  return $BookingFailureCopyWith<$Res>(_self.lastBookingFailure!, (value) {
    return _then(_self.copyWith(lastBookingFailure: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookingState].
extension BookingStatePatterns on BookingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingState value)  $default,){
final _that = this;
switch (_that) {
case _BookingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingState value)?  $default,){
final _that = this;
switch (_that) {
case _BookingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String query,  bool availableOnly,  List<Doctor> doctors,  bool isLoading,  bool isRefreshing,  BookingFailure? lastBookingFailure,  String? searchError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingState() when $default != null:
return $default(_that.query,_that.availableOnly,_that.doctors,_that.isLoading,_that.isRefreshing,_that.lastBookingFailure,_that.searchError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String query,  bool availableOnly,  List<Doctor> doctors,  bool isLoading,  bool isRefreshing,  BookingFailure? lastBookingFailure,  String? searchError)  $default,) {final _that = this;
switch (_that) {
case _BookingState():
return $default(_that.query,_that.availableOnly,_that.doctors,_that.isLoading,_that.isRefreshing,_that.lastBookingFailure,_that.searchError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String query,  bool availableOnly,  List<Doctor> doctors,  bool isLoading,  bool isRefreshing,  BookingFailure? lastBookingFailure,  String? searchError)?  $default,) {final _that = this;
switch (_that) {
case _BookingState() when $default != null:
return $default(_that.query,_that.availableOnly,_that.doctors,_that.isLoading,_that.isRefreshing,_that.lastBookingFailure,_that.searchError);case _:
  return null;

}
}

}

/// @nodoc


class _BookingState implements BookingState {
  const _BookingState({this.query = '', this.availableOnly = false,  List<Doctor> doctors = const <Doctor>[], this.isLoading = false, this.isRefreshing = false, this.lastBookingFailure, this.searchError}): _doctors = doctors;
  

@override@JsonKey() final  String query;
@override@JsonKey() final  bool availableOnly;
 final  List<Doctor> _doctors;
@override@JsonKey() List<Doctor> get doctors {
  if (_doctors is EqualUnmodifiableListView) return _doctors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_doctors);
}

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isRefreshing;
@override final  BookingFailure? lastBookingFailure;
@override final  String? searchError;

/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingStateCopyWith<_BookingState> get copyWith => __$BookingStateCopyWithImpl<_BookingState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingState&&(identical(other.query, query) || other.query == query)&&(identical(other.availableOnly, availableOnly) || other.availableOnly == availableOnly)&&const DeepCollectionEquality().equals(other.doctors, _doctors)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isRefreshing, isRefreshing) || other.isRefreshing == isRefreshing)&&(identical(other.lastBookingFailure, lastBookingFailure) || other.lastBookingFailure == lastBookingFailure)&&(identical(other.searchError, searchError) || other.searchError == searchError));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,availableOnly,const DeepCollectionEquality().hash(_doctors),isLoading,isRefreshing,lastBookingFailure,searchError);
}

@override
String toString() {
    return 'BookingState(query: $query, availableOnly: $availableOnly, doctors: $doctors, isLoading: $isLoading, isRefreshing: $isRefreshing, lastBookingFailure: $lastBookingFailure, searchError: $searchError)';
}


}

/// @nodoc
abstract mixin class _$BookingStateCopyWith<$Res> implements $BookingStateCopyWith<$Res> {
  factory _$BookingStateCopyWith(_BookingState value, $Res Function(_BookingState) _then) = __$BookingStateCopyWithImpl;
@override @useResult
$Res call({
 String query, bool availableOnly, List<Doctor> doctors, bool isLoading, bool isRefreshing, BookingFailure? lastBookingFailure, String? searchError
});


@override $BookingFailureCopyWith<$Res>? get lastBookingFailure;

}
/// @nodoc
class __$BookingStateCopyWithImpl<$Res>
    implements _$BookingStateCopyWith<$Res> {
  __$BookingStateCopyWithImpl(this._self, this._then);

  final _BookingState _self;
  final $Res Function(_BookingState) _then;

/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? availableOnly = null,Object? doctors = null,Object? isLoading = null,Object? isRefreshing = null,Object? lastBookingFailure = freezed,Object? searchError = freezed,}) {
  return _then(_BookingState(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,availableOnly: null == availableOnly ? _self.availableOnly : availableOnly // ignore: cast_nullable_to_non_nullable
as bool,doctors: null == doctors ? _self._doctors : doctors // ignore: cast_nullable_to_non_nullable
as List<Doctor>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isRefreshing: null == isRefreshing ? _self.isRefreshing : isRefreshing // ignore: cast_nullable_to_non_nullable
as bool,lastBookingFailure: freezed == lastBookingFailure ? _self.lastBookingFailure : lastBookingFailure // ignore: cast_nullable_to_non_nullable
as BookingFailure?,searchError: freezed == searchError ? _self.searchError : searchError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingFailureCopyWith<$Res>? get lastBookingFailure {
    if (_self.lastBookingFailure == null) {
    return null;
  }

  return $BookingFailureCopyWith<$Res>(_self.lastBookingFailure!, (value) {
    return _then(_self.copyWith(lastBookingFailure: value));
  });
}
}

// dart format on
