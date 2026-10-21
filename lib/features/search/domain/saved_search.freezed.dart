// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'saved_search.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SavedSearch {

 int get id; String get name;/// Full filter, including the free-text query (city, ZIP, county...).
 PropertyFilter get filter;/// Optional circular map area (set together with [radiusMiles]).
 GeoPoint? get center; double? get radiusMiles; bool get alertsEnabled; DateTime get createdAt; DateTime? get lastCheckedAt;/// Ids that matched at the last check; anything new raises an alert.
 List<String> get knownIds;/// New matches since the user last opened this search.
 int get unseenCount;
/// Create a copy of SavedSearch
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedSearchCopyWith<SavedSearch> get copyWith => _$SavedSearchCopyWithImpl<SavedSearch>(this as SavedSearch, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SavedSearch;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedSearch&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&(identical(other.center, _this.center) || other.center == _this.center)&&(identical(other.radiusMiles, _this.radiusMiles) || other.radiusMiles == _this.radiusMiles)&&(identical(other.alertsEnabled, _this.alertsEnabled) || other.alertsEnabled == _this.alertsEnabled)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.lastCheckedAt, _this.lastCheckedAt) || other.lastCheckedAt == _this.lastCheckedAt)&&const DeepCollectionEquality().equals(other.knownIds, _this.knownIds)&&(identical(other.unseenCount, _this.unseenCount) || other.unseenCount == _this.unseenCount));
}


@override
int get hashCode {
  final _this = this as SavedSearch;
  return Object.hash(runtimeType,_this.id,_this.name,_this.filter,_this.center,_this.radiusMiles,_this.alertsEnabled,_this.createdAt,_this.lastCheckedAt,const DeepCollectionEquality().hash(_this.knownIds),_this.unseenCount);
}

@override
String toString() {
  final _this = this as SavedSearch;
  return 'SavedSearch(id: ${_this.id}, name: ${_this.name}, filter: ${_this.filter}, center: ${_this.center}, radiusMiles: ${_this.radiusMiles}, alertsEnabled: ${_this.alertsEnabled}, createdAt: ${_this.createdAt}, lastCheckedAt: ${_this.lastCheckedAt}, knownIds: ${_this.knownIds}, unseenCount: ${_this.unseenCount})';
}


}

/// @nodoc
abstract mixin class $SavedSearchCopyWith<$Res>  {
  factory $SavedSearchCopyWith(SavedSearch value, $Res Function(SavedSearch) _then) = _$SavedSearchCopyWithImpl;
@useResult
$Res call({
 int id, String name, PropertyFilter filter, GeoPoint? center, double? radiusMiles, bool alertsEnabled, DateTime createdAt, DateTime? lastCheckedAt, List<String> knownIds, int unseenCount
});


$PropertyFilterCopyWith<$Res> get filter;$GeoPointCopyWith<$Res>? get center;

}
/// @nodoc
class _$SavedSearchCopyWithImpl<$Res>
    implements $SavedSearchCopyWith<$Res> {
  _$SavedSearchCopyWithImpl(this._self, this._then);

  final SavedSearch _self;
  final $Res Function(SavedSearch) _then;

/// Create a copy of SavedSearch
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? filter = null,Object? center = freezed,Object? radiusMiles = freezed,Object? alertsEnabled = null,Object? createdAt = null,Object? lastCheckedAt = freezed,Object? knownIds = null,Object? unseenCount = null,}) {
  return _then(SavedSearch(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as PropertyFilter,center: freezed == center ? _self.center : center // ignore: cast_nullable_to_non_nullable
as GeoPoint?,radiusMiles: freezed == radiusMiles ? _self.radiusMiles : radiusMiles // ignore: cast_nullable_to_non_nullable
as double?,alertsEnabled: null == alertsEnabled ? _self.alertsEnabled : alertsEnabled // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastCheckedAt: freezed == lastCheckedAt ? _self.lastCheckedAt : lastCheckedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,knownIds: null == knownIds ? _self.knownIds : knownIds // ignore: cast_nullable_to_non_nullable
as List<String>,unseenCount: null == unseenCount ? _self.unseenCount : unseenCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of SavedSearch
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PropertyFilterCopyWith<$Res> get filter {
  
  return $PropertyFilterCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}/// Create a copy of SavedSearch
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GeoPointCopyWith<$Res>? get center {
    if (_self.center == null) {
    return null;
  }

  return $GeoPointCopyWith<$Res>(_self.center!, (value) {
    return _then(_self.copyWith(center: value));
  });
}
}


/// Adds pattern-matching-related methods to [SavedSearch].
extension SavedSearchPatterns on SavedSearch {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SavedSearch value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SavedSearch() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SavedSearch value)  $default,){
final _that = this;
switch (_that) {
case _SavedSearch():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SavedSearch value)?  $default,){
final _that = this;
switch (_that) {
case _SavedSearch() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  PropertyFilter filter,  GeoPoint? center,  double? radiusMiles,  bool alertsEnabled,  DateTime createdAt,  DateTime? lastCheckedAt,  List<String> knownIds,  int unseenCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SavedSearch() when $default != null:
return $default(_that.id,_that.name,_that.filter,_that.center,_that.radiusMiles,_that.alertsEnabled,_that.createdAt,_that.lastCheckedAt,_that.knownIds,_that.unseenCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  PropertyFilter filter,  GeoPoint? center,  double? radiusMiles,  bool alertsEnabled,  DateTime createdAt,  DateTime? lastCheckedAt,  List<String> knownIds,  int unseenCount)  $default,) {final _that = this;
switch (_that) {
case _SavedSearch():
return $default(_that.id,_that.name,_that.filter,_that.center,_that.radiusMiles,_that.alertsEnabled,_that.createdAt,_that.lastCheckedAt,_that.knownIds,_that.unseenCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  PropertyFilter filter,  GeoPoint? center,  double? radiusMiles,  bool alertsEnabled,  DateTime createdAt,  DateTime? lastCheckedAt,  List<String> knownIds,  int unseenCount)?  $default,) {final _that = this;
switch (_that) {
case _SavedSearch() when $default != null:
return $default(_that.id,_that.name,_that.filter,_that.center,_that.radiusMiles,_that.alertsEnabled,_that.createdAt,_that.lastCheckedAt,_that.knownIds,_that.unseenCount);case _:
  return null;

}
}

}

/// @nodoc


class _SavedSearch extends SavedSearch {
  const _SavedSearch({required this.id, required this.name, required this.filter, this.center, this.radiusMiles, this.alertsEnabled = true, required this.createdAt, this.lastCheckedAt,  List<String> knownIds = const <String>[], this.unseenCount = 0}): _knownIds = knownIds,super._();
  

@override final  int id;
@override final  String name;
/// Full filter, including the free-text query (city, ZIP, county...).
@override final  PropertyFilter filter;
/// Optional circular map area (set together with [radiusMiles]).
@override final  GeoPoint? center;
@override final  double? radiusMiles;
@override@JsonKey() final  bool alertsEnabled;
@override final  DateTime createdAt;
@override final  DateTime? lastCheckedAt;
/// Ids that matched at the last check; anything new raises an alert.
 final  List<String> _knownIds;
/// Ids that matched at the last check; anything new raises an alert.
@override@JsonKey() List<String> get knownIds {
  if (_knownIds is EqualUnmodifiableListView) return _knownIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_knownIds);
}

/// New matches since the user last opened this search.
@override@JsonKey() final  int unseenCount;

/// Create a copy of SavedSearch
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavedSearchCopyWith<_SavedSearch> get copyWith => __$SavedSearchCopyWithImpl<_SavedSearch>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavedSearch&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.center, center) || other.center == center)&&(identical(other.radiusMiles, radiusMiles) || other.radiusMiles == radiusMiles)&&(identical(other.alertsEnabled, alertsEnabled) || other.alertsEnabled == alertsEnabled)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastCheckedAt, lastCheckedAt) || other.lastCheckedAt == lastCheckedAt)&&const DeepCollectionEquality().equals(other.knownIds, _knownIds)&&(identical(other.unseenCount, unseenCount) || other.unseenCount == unseenCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,filter,center,radiusMiles,alertsEnabled,createdAt,lastCheckedAt,const DeepCollectionEquality().hash(_knownIds),unseenCount);
}

@override
String toString() {
    return 'SavedSearch(id: $id, name: $name, filter: $filter, center: $center, radiusMiles: $radiusMiles, alertsEnabled: $alertsEnabled, createdAt: $createdAt, lastCheckedAt: $lastCheckedAt, knownIds: $knownIds, unseenCount: $unseenCount)';
}


}

/// @nodoc
abstract mixin class _$SavedSearchCopyWith<$Res> implements $SavedSearchCopyWith<$Res> {
  factory _$SavedSearchCopyWith(_SavedSearch value, $Res Function(_SavedSearch) _then) = __$SavedSearchCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, PropertyFilter filter, GeoPoint? center, double? radiusMiles, bool alertsEnabled, DateTime createdAt, DateTime? lastCheckedAt, List<String> knownIds, int unseenCount
});


@override $PropertyFilterCopyWith<$Res> get filter;@override $GeoPointCopyWith<$Res>? get center;

}
/// @nodoc
class __$SavedSearchCopyWithImpl<$Res>
    implements _$SavedSearchCopyWith<$Res> {
  __$SavedSearchCopyWithImpl(this._self, this._then);

  final _SavedSearch _self;
  final $Res Function(_SavedSearch) _then;

/// Create a copy of SavedSearch
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? filter = null,Object? center = freezed,Object? radiusMiles = freezed,Object? alertsEnabled = null,Object? createdAt = null,Object? lastCheckedAt = freezed,Object? knownIds = null,Object? unseenCount = null,}) {
  return _then(_SavedSearch(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as PropertyFilter,center: freezed == center ? _self.center : center // ignore: cast_nullable_to_non_nullable
as GeoPoint?,radiusMiles: freezed == radiusMiles ? _self.radiusMiles : radiusMiles // ignore: cast_nullable_to_non_nullable
as double?,alertsEnabled: null == alertsEnabled ? _self.alertsEnabled : alertsEnabled // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastCheckedAt: freezed == lastCheckedAt ? _self.lastCheckedAt : lastCheckedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,knownIds: null == knownIds ? _self._knownIds : knownIds // ignore: cast_nullable_to_non_nullable
as List<String>,unseenCount: null == unseenCount ? _self.unseenCount : unseenCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of SavedSearch
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PropertyFilterCopyWith<$Res> get filter {
  
  return $PropertyFilterCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}/// Create a copy of SavedSearch
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GeoPointCopyWith<$Res>? get center {
    if (_self.center == null) {
    return null;
  }

  return $GeoPointCopyWith<$Res>(_self.center!, (value) {
    return _then(_self.copyWith(center: value));
  });
}
}

// dart format on
