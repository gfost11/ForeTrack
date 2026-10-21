// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'watchlist_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WatchlistEntry {

 String get propertyId; DateTime get savedAt;/// Property state when the user last acknowledged it.
 PropertyStage get snapshotStage; DateTime? get snapshotAuctionDate; int? get snapshotPrice; List<String> get tags;
/// Create a copy of WatchlistEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchlistEntryCopyWith<WatchlistEntry> get copyWith => _$WatchlistEntryCopyWithImpl<WatchlistEntry>(this as WatchlistEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WatchlistEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchlistEntry&&(identical(other.propertyId, _this.propertyId) || other.propertyId == _this.propertyId)&&(identical(other.savedAt, _this.savedAt) || other.savedAt == _this.savedAt)&&(identical(other.snapshotStage, _this.snapshotStage) || other.snapshotStage == _this.snapshotStage)&&(identical(other.snapshotAuctionDate, _this.snapshotAuctionDate) || other.snapshotAuctionDate == _this.snapshotAuctionDate)&&(identical(other.snapshotPrice, _this.snapshotPrice) || other.snapshotPrice == _this.snapshotPrice)&&const DeepCollectionEquality().equals(other.tags, _this.tags));
}


@override
int get hashCode {
  final _this = this as WatchlistEntry;
  return Object.hash(runtimeType,_this.propertyId,_this.savedAt,_this.snapshotStage,_this.snapshotAuctionDate,_this.snapshotPrice,const DeepCollectionEquality().hash(_this.tags));
}

@override
String toString() {
  final _this = this as WatchlistEntry;
  return 'WatchlistEntry(propertyId: ${_this.propertyId}, savedAt: ${_this.savedAt}, snapshotStage: ${_this.snapshotStage}, snapshotAuctionDate: ${_this.snapshotAuctionDate}, snapshotPrice: ${_this.snapshotPrice}, tags: ${_this.tags})';
}


}

/// @nodoc
abstract mixin class $WatchlistEntryCopyWith<$Res>  {
  factory $WatchlistEntryCopyWith(WatchlistEntry value, $Res Function(WatchlistEntry) _then) = _$WatchlistEntryCopyWithImpl;
@useResult
$Res call({
 String propertyId, DateTime savedAt, PropertyStage snapshotStage, DateTime? snapshotAuctionDate, int? snapshotPrice, List<String> tags
});




}
/// @nodoc
class _$WatchlistEntryCopyWithImpl<$Res>
    implements $WatchlistEntryCopyWith<$Res> {
  _$WatchlistEntryCopyWithImpl(this._self, this._then);

  final WatchlistEntry _self;
  final $Res Function(WatchlistEntry) _then;

/// Create a copy of WatchlistEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? propertyId = null,Object? savedAt = null,Object? snapshotStage = null,Object? snapshotAuctionDate = freezed,Object? snapshotPrice = freezed,Object? tags = null,}) {
  return _then(WatchlistEntry(
propertyId: null == propertyId ? _self.propertyId : propertyId // ignore: cast_nullable_to_non_nullable
as String,savedAt: null == savedAt ? _self.savedAt : savedAt // ignore: cast_nullable_to_non_nullable
as DateTime,snapshotStage: null == snapshotStage ? _self.snapshotStage : snapshotStage // ignore: cast_nullable_to_non_nullable
as PropertyStage,snapshotAuctionDate: freezed == snapshotAuctionDate ? _self.snapshotAuctionDate : snapshotAuctionDate // ignore: cast_nullable_to_non_nullable
as DateTime?,snapshotPrice: freezed == snapshotPrice ? _self.snapshotPrice : snapshotPrice // ignore: cast_nullable_to_non_nullable
as int?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [WatchlistEntry].
extension WatchlistEntryPatterns on WatchlistEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WatchlistEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchlistEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WatchlistEntry value)  $default,){
final _that = this;
switch (_that) {
case _WatchlistEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WatchlistEntry value)?  $default,){
final _that = this;
switch (_that) {
case _WatchlistEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String propertyId,  DateTime savedAt,  PropertyStage snapshotStage,  DateTime? snapshotAuctionDate,  int? snapshotPrice,  List<String> tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchlistEntry() when $default != null:
return $default(_that.propertyId,_that.savedAt,_that.snapshotStage,_that.snapshotAuctionDate,_that.snapshotPrice,_that.tags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String propertyId,  DateTime savedAt,  PropertyStage snapshotStage,  DateTime? snapshotAuctionDate,  int? snapshotPrice,  List<String> tags)  $default,) {final _that = this;
switch (_that) {
case _WatchlistEntry():
return $default(_that.propertyId,_that.savedAt,_that.snapshotStage,_that.snapshotAuctionDate,_that.snapshotPrice,_that.tags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String propertyId,  DateTime savedAt,  PropertyStage snapshotStage,  DateTime? snapshotAuctionDate,  int? snapshotPrice,  List<String> tags)?  $default,) {final _that = this;
switch (_that) {
case _WatchlistEntry() when $default != null:
return $default(_that.propertyId,_that.savedAt,_that.snapshotStage,_that.snapshotAuctionDate,_that.snapshotPrice,_that.tags);case _:
  return null;

}
}

}

/// @nodoc


class _WatchlistEntry extends WatchlistEntry {
  const _WatchlistEntry({required this.propertyId, required this.savedAt, required this.snapshotStage, this.snapshotAuctionDate, this.snapshotPrice,  List<String> tags = const <String>[]}): _tags = tags,super._();
  

@override final  String propertyId;
@override final  DateTime savedAt;
/// Property state when the user last acknowledged it.
@override final  PropertyStage snapshotStage;
@override final  DateTime? snapshotAuctionDate;
@override final  int? snapshotPrice;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}


/// Create a copy of WatchlistEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchlistEntryCopyWith<_WatchlistEntry> get copyWith => __$WatchlistEntryCopyWithImpl<_WatchlistEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchlistEntry&&(identical(other.propertyId, propertyId) || other.propertyId == propertyId)&&(identical(other.savedAt, savedAt) || other.savedAt == savedAt)&&(identical(other.snapshotStage, snapshotStage) || other.snapshotStage == snapshotStage)&&(identical(other.snapshotAuctionDate, snapshotAuctionDate) || other.snapshotAuctionDate == snapshotAuctionDate)&&(identical(other.snapshotPrice, snapshotPrice) || other.snapshotPrice == snapshotPrice)&&const DeepCollectionEquality().equals(other.tags, _tags));
}


@override
int get hashCode {
    return Object.hash(runtimeType,propertyId,savedAt,snapshotStage,snapshotAuctionDate,snapshotPrice,const DeepCollectionEquality().hash(_tags));
}

@override
String toString() {
    return 'WatchlistEntry(propertyId: $propertyId, savedAt: $savedAt, snapshotStage: $snapshotStage, snapshotAuctionDate: $snapshotAuctionDate, snapshotPrice: $snapshotPrice, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$WatchlistEntryCopyWith<$Res> implements $WatchlistEntryCopyWith<$Res> {
  factory _$WatchlistEntryCopyWith(_WatchlistEntry value, $Res Function(_WatchlistEntry) _then) = __$WatchlistEntryCopyWithImpl;
@override @useResult
$Res call({
 String propertyId, DateTime savedAt, PropertyStage snapshotStage, DateTime? snapshotAuctionDate, int? snapshotPrice, List<String> tags
});




}
/// @nodoc
class __$WatchlistEntryCopyWithImpl<$Res>
    implements _$WatchlistEntryCopyWith<$Res> {
  __$WatchlistEntryCopyWithImpl(this._self, this._then);

  final _WatchlistEntry _self;
  final $Res Function(_WatchlistEntry) _then;

/// Create a copy of WatchlistEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? propertyId = null,Object? savedAt = null,Object? snapshotStage = null,Object? snapshotAuctionDate = freezed,Object? snapshotPrice = freezed,Object? tags = null,}) {
  return _then(_WatchlistEntry(
propertyId: null == propertyId ? _self.propertyId : propertyId // ignore: cast_nullable_to_non_nullable
as String,savedAt: null == savedAt ? _self.savedAt : savedAt // ignore: cast_nullable_to_non_nullable
as DateTime,snapshotStage: null == snapshotStage ? _self.snapshotStage : snapshotStage // ignore: cast_nullable_to_non_nullable
as PropertyStage,snapshotAuctionDate: freezed == snapshotAuctionDate ? _self.snapshotAuctionDate : snapshotAuctionDate // ignore: cast_nullable_to_non_nullable
as DateTime?,snapshotPrice: freezed == snapshotPrice ? _self.snapshotPrice : snapshotPrice // ignore: cast_nullable_to_non_nullable
as int?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$PropertyNote {

 int get id; String get propertyId; String get body; DateTime get createdAt;
/// Create a copy of PropertyNote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropertyNoteCopyWith<PropertyNote> get copyWith => _$PropertyNoteCopyWithImpl<PropertyNote>(this as PropertyNote, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PropertyNote;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PropertyNote&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.propertyId, _this.propertyId) || other.propertyId == _this.propertyId)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}


@override
int get hashCode {
  final _this = this as PropertyNote;
  return Object.hash(runtimeType,_this.id,_this.propertyId,_this.body,_this.createdAt);
}

@override
String toString() {
  final _this = this as PropertyNote;
  return 'PropertyNote(id: ${_this.id}, propertyId: ${_this.propertyId}, body: ${_this.body}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $PropertyNoteCopyWith<$Res>  {
  factory $PropertyNoteCopyWith(PropertyNote value, $Res Function(PropertyNote) _then) = _$PropertyNoteCopyWithImpl;
@useResult
$Res call({
 int id, String propertyId, String body, DateTime createdAt
});




}
/// @nodoc
class _$PropertyNoteCopyWithImpl<$Res>
    implements $PropertyNoteCopyWith<$Res> {
  _$PropertyNoteCopyWithImpl(this._self, this._then);

  final PropertyNote _self;
  final $Res Function(PropertyNote) _then;

/// Create a copy of PropertyNote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? propertyId = null,Object? body = null,Object? createdAt = null,}) {
  return _then(PropertyNote(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,propertyId: null == propertyId ? _self.propertyId : propertyId // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [PropertyNote].
extension PropertyNotePatterns on PropertyNote {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PropertyNote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PropertyNote() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PropertyNote value)  $default,){
final _that = this;
switch (_that) {
case _PropertyNote():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PropertyNote value)?  $default,){
final _that = this;
switch (_that) {
case _PropertyNote() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String propertyId,  String body,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PropertyNote() when $default != null:
return $default(_that.id,_that.propertyId,_that.body,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String propertyId,  String body,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _PropertyNote():
return $default(_that.id,_that.propertyId,_that.body,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String propertyId,  String body,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _PropertyNote() when $default != null:
return $default(_that.id,_that.propertyId,_that.body,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _PropertyNote implements PropertyNote {
  const _PropertyNote({required this.id, required this.propertyId, required this.body, required this.createdAt});
  

@override final  int id;
@override final  String propertyId;
@override final  String body;
@override final  DateTime createdAt;

/// Create a copy of PropertyNote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PropertyNoteCopyWith<_PropertyNote> get copyWith => __$PropertyNoteCopyWithImpl<_PropertyNote>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PropertyNote&&(identical(other.id, id) || other.id == id)&&(identical(other.propertyId, propertyId) || other.propertyId == propertyId)&&(identical(other.body, body) || other.body == body)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,propertyId,body,createdAt);
}

@override
String toString() {
    return 'PropertyNote(id: $id, propertyId: $propertyId, body: $body, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$PropertyNoteCopyWith<$Res> implements $PropertyNoteCopyWith<$Res> {
  factory _$PropertyNoteCopyWith(_PropertyNote value, $Res Function(_PropertyNote) _then) = __$PropertyNoteCopyWithImpl;
@override @useResult
$Res call({
 int id, String propertyId, String body, DateTime createdAt
});




}
/// @nodoc
class __$PropertyNoteCopyWithImpl<$Res>
    implements _$PropertyNoteCopyWith<$Res> {
  __$PropertyNoteCopyWithImpl(this._self, this._then);

  final _PropertyNote _self;
  final $Res Function(_PropertyNote) _then;

/// Create a copy of PropertyNote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? propertyId = null,Object? body = null,Object? createdAt = null,}) {
  return _then(_PropertyNote(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,propertyId: null == propertyId ? _self.propertyId : propertyId // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
