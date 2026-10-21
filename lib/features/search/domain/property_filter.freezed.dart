// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'property_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PropertyFilter {

/// Free text matched against address, city, ZIP, county and APN.
 String get query;/// Empty means every active stage (sold/removed is hidden by default).
 Set<PropertyStage> get stages; int? get minPrice; int? get maxPrice; int? get minBeds; double? get minBaths; Set<PropertyType> get propertyTypes; DateTime? get auctionFrom; DateTime? get auctionTo;/// Minimum estimated equity as a percentage of value (0–100).
 double? get minEquityPercent; SortOption get sort;
/// Create a copy of PropertyFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropertyFilterCopyWith<PropertyFilter> get copyWith => _$PropertyFilterCopyWithImpl<PropertyFilter>(this as PropertyFilter, _$identity);

  /// Serializes this PropertyFilter to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PropertyFilter;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PropertyFilter&&(identical(other.query, _this.query) || other.query == _this.query)&&const DeepCollectionEquality().equals(other.stages, _this.stages)&&(identical(other.minPrice, _this.minPrice) || other.minPrice == _this.minPrice)&&(identical(other.maxPrice, _this.maxPrice) || other.maxPrice == _this.maxPrice)&&(identical(other.minBeds, _this.minBeds) || other.minBeds == _this.minBeds)&&(identical(other.minBaths, _this.minBaths) || other.minBaths == _this.minBaths)&&const DeepCollectionEquality().equals(other.propertyTypes, _this.propertyTypes)&&(identical(other.auctionFrom, _this.auctionFrom) || other.auctionFrom == _this.auctionFrom)&&(identical(other.auctionTo, _this.auctionTo) || other.auctionTo == _this.auctionTo)&&(identical(other.minEquityPercent, _this.minEquityPercent) || other.minEquityPercent == _this.minEquityPercent)&&(identical(other.sort, _this.sort) || other.sort == _this.sort));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PropertyFilter;
  return Object.hash(runtimeType,_this.query,const DeepCollectionEquality().hash(_this.stages),_this.minPrice,_this.maxPrice,_this.minBeds,_this.minBaths,const DeepCollectionEquality().hash(_this.propertyTypes),_this.auctionFrom,_this.auctionTo,_this.minEquityPercent,_this.sort);
}

@override
String toString() {
  final _this = this as PropertyFilter;
  return 'PropertyFilter(query: ${_this.query}, stages: ${_this.stages}, minPrice: ${_this.minPrice}, maxPrice: ${_this.maxPrice}, minBeds: ${_this.minBeds}, minBaths: ${_this.minBaths}, propertyTypes: ${_this.propertyTypes}, auctionFrom: ${_this.auctionFrom}, auctionTo: ${_this.auctionTo}, minEquityPercent: ${_this.minEquityPercent}, sort: ${_this.sort})';
}


}

/// @nodoc
abstract mixin class $PropertyFilterCopyWith<$Res>  {
  factory $PropertyFilterCopyWith(PropertyFilter value, $Res Function(PropertyFilter) _then) = _$PropertyFilterCopyWithImpl;
@useResult
$Res call({
 String query, Set<PropertyStage> stages, int? minPrice, int? maxPrice, int? minBeds, double? minBaths, Set<PropertyType> propertyTypes, DateTime? auctionFrom, DateTime? auctionTo, double? minEquityPercent, SortOption sort
});




}
/// @nodoc
class _$PropertyFilterCopyWithImpl<$Res>
    implements $PropertyFilterCopyWith<$Res> {
  _$PropertyFilterCopyWithImpl(this._self, this._then);

  final PropertyFilter _self;
  final $Res Function(PropertyFilter) _then;

/// Create a copy of PropertyFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,Object? stages = null,Object? minPrice = freezed,Object? maxPrice = freezed,Object? minBeds = freezed,Object? minBaths = freezed,Object? propertyTypes = null,Object? auctionFrom = freezed,Object? auctionTo = freezed,Object? minEquityPercent = freezed,Object? sort = null,}) {
  return _then(PropertyFilter(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,stages: null == stages ? _self.stages : stages // ignore: cast_nullable_to_non_nullable
as Set<PropertyStage>,minPrice: freezed == minPrice ? _self.minPrice : minPrice // ignore: cast_nullable_to_non_nullable
as int?,maxPrice: freezed == maxPrice ? _self.maxPrice : maxPrice // ignore: cast_nullable_to_non_nullable
as int?,minBeds: freezed == minBeds ? _self.minBeds : minBeds // ignore: cast_nullable_to_non_nullable
as int?,minBaths: freezed == minBaths ? _self.minBaths : minBaths // ignore: cast_nullable_to_non_nullable
as double?,propertyTypes: null == propertyTypes ? _self.propertyTypes : propertyTypes // ignore: cast_nullable_to_non_nullable
as Set<PropertyType>,auctionFrom: freezed == auctionFrom ? _self.auctionFrom : auctionFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,auctionTo: freezed == auctionTo ? _self.auctionTo : auctionTo // ignore: cast_nullable_to_non_nullable
as DateTime?,minEquityPercent: freezed == minEquityPercent ? _self.minEquityPercent : minEquityPercent // ignore: cast_nullable_to_non_nullable
as double?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as SortOption,
  ));
}

}


/// Adds pattern-matching-related methods to [PropertyFilter].
extension PropertyFilterPatterns on PropertyFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PropertyFilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PropertyFilter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PropertyFilter value)  $default,){
final _that = this;
switch (_that) {
case _PropertyFilter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PropertyFilter value)?  $default,){
final _that = this;
switch (_that) {
case _PropertyFilter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String query,  Set<PropertyStage> stages,  int? minPrice,  int? maxPrice,  int? minBeds,  double? minBaths,  Set<PropertyType> propertyTypes,  DateTime? auctionFrom,  DateTime? auctionTo,  double? minEquityPercent,  SortOption sort)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PropertyFilter() when $default != null:
return $default(_that.query,_that.stages,_that.minPrice,_that.maxPrice,_that.minBeds,_that.minBaths,_that.propertyTypes,_that.auctionFrom,_that.auctionTo,_that.minEquityPercent,_that.sort);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String query,  Set<PropertyStage> stages,  int? minPrice,  int? maxPrice,  int? minBeds,  double? minBaths,  Set<PropertyType> propertyTypes,  DateTime? auctionFrom,  DateTime? auctionTo,  double? minEquityPercent,  SortOption sort)  $default,) {final _that = this;
switch (_that) {
case _PropertyFilter():
return $default(_that.query,_that.stages,_that.minPrice,_that.maxPrice,_that.minBeds,_that.minBaths,_that.propertyTypes,_that.auctionFrom,_that.auctionTo,_that.minEquityPercent,_that.sort);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String query,  Set<PropertyStage> stages,  int? minPrice,  int? maxPrice,  int? minBeds,  double? minBaths,  Set<PropertyType> propertyTypes,  DateTime? auctionFrom,  DateTime? auctionTo,  double? minEquityPercent,  SortOption sort)?  $default,) {final _that = this;
switch (_that) {
case _PropertyFilter() when $default != null:
return $default(_that.query,_that.stages,_that.minPrice,_that.maxPrice,_that.minBeds,_that.minBaths,_that.propertyTypes,_that.auctionFrom,_that.auctionTo,_that.minEquityPercent,_that.sort);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PropertyFilter extends PropertyFilter {
  const _PropertyFilter({this.query = '',  Set<PropertyStage> stages = const <PropertyStage>{}, this.minPrice, this.maxPrice, this.minBeds, this.minBaths,  Set<PropertyType> propertyTypes = const <PropertyType>{}, this.auctionFrom, this.auctionTo, this.minEquityPercent, this.sort = SortOption.newest}): _stages = stages,_propertyTypes = propertyTypes,super._();
  factory _PropertyFilter.fromJson(Map<String, dynamic> json) => _$PropertyFilterFromJson(json);

/// Free text matched against address, city, ZIP, county and APN.
@override@JsonKey() final  String query;
/// Empty means every active stage (sold/removed is hidden by default).
 final  Set<PropertyStage> _stages;
/// Empty means every active stage (sold/removed is hidden by default).
@override@JsonKey() Set<PropertyStage> get stages {
  if (_stages is EqualUnmodifiableSetView) return _stages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_stages);
}

@override final  int? minPrice;
@override final  int? maxPrice;
@override final  int? minBeds;
@override final  double? minBaths;
 final  Set<PropertyType> _propertyTypes;
@override@JsonKey() Set<PropertyType> get propertyTypes {
  if (_propertyTypes is EqualUnmodifiableSetView) return _propertyTypes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_propertyTypes);
}

@override final  DateTime? auctionFrom;
@override final  DateTime? auctionTo;
/// Minimum estimated equity as a percentage of value (0–100).
@override final  double? minEquityPercent;
@override@JsonKey() final  SortOption sort;

/// Create a copy of PropertyFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PropertyFilterCopyWith<_PropertyFilter> get copyWith => __$PropertyFilterCopyWithImpl<_PropertyFilter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PropertyFilterToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PropertyFilter&&(identical(other.query, query) || other.query == query)&&const DeepCollectionEquality().equals(other.stages, _stages)&&(identical(other.minPrice, minPrice) || other.minPrice == minPrice)&&(identical(other.maxPrice, maxPrice) || other.maxPrice == maxPrice)&&(identical(other.minBeds, minBeds) || other.minBeds == minBeds)&&(identical(other.minBaths, minBaths) || other.minBaths == minBaths)&&const DeepCollectionEquality().equals(other.propertyTypes, _propertyTypes)&&(identical(other.auctionFrom, auctionFrom) || other.auctionFrom == auctionFrom)&&(identical(other.auctionTo, auctionTo) || other.auctionTo == auctionTo)&&(identical(other.minEquityPercent, minEquityPercent) || other.minEquityPercent == minEquityPercent)&&(identical(other.sort, sort) || other.sort == sort));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,query,const DeepCollectionEquality().hash(_stages),minPrice,maxPrice,minBeds,minBaths,const DeepCollectionEquality().hash(_propertyTypes),auctionFrom,auctionTo,minEquityPercent,sort);
}

@override
String toString() {
    return 'PropertyFilter(query: $query, stages: $stages, minPrice: $minPrice, maxPrice: $maxPrice, minBeds: $minBeds, minBaths: $minBaths, propertyTypes: $propertyTypes, auctionFrom: $auctionFrom, auctionTo: $auctionTo, minEquityPercent: $minEquityPercent, sort: $sort)';
}


}

/// @nodoc
abstract mixin class _$PropertyFilterCopyWith<$Res> implements $PropertyFilterCopyWith<$Res> {
  factory _$PropertyFilterCopyWith(_PropertyFilter value, $Res Function(_PropertyFilter) _then) = __$PropertyFilterCopyWithImpl;
@override @useResult
$Res call({
 String query, Set<PropertyStage> stages, int? minPrice, int? maxPrice, int? minBeds, double? minBaths, Set<PropertyType> propertyTypes, DateTime? auctionFrom, DateTime? auctionTo, double? minEquityPercent, SortOption sort
});




}
/// @nodoc
class __$PropertyFilterCopyWithImpl<$Res>
    implements _$PropertyFilterCopyWith<$Res> {
  __$PropertyFilterCopyWithImpl(this._self, this._then);

  final _PropertyFilter _self;
  final $Res Function(_PropertyFilter) _then;

/// Create a copy of PropertyFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? stages = null,Object? minPrice = freezed,Object? maxPrice = freezed,Object? minBeds = freezed,Object? minBaths = freezed,Object? propertyTypes = null,Object? auctionFrom = freezed,Object? auctionTo = freezed,Object? minEquityPercent = freezed,Object? sort = null,}) {
  return _then(_PropertyFilter(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,stages: null == stages ? _self._stages : stages // ignore: cast_nullable_to_non_nullable
as Set<PropertyStage>,minPrice: freezed == minPrice ? _self.minPrice : minPrice // ignore: cast_nullable_to_non_nullable
as int?,maxPrice: freezed == maxPrice ? _self.maxPrice : maxPrice // ignore: cast_nullable_to_non_nullable
as int?,minBeds: freezed == minBeds ? _self.minBeds : minBeds // ignore: cast_nullable_to_non_nullable
as int?,minBaths: freezed == minBaths ? _self.minBaths : minBaths // ignore: cast_nullable_to_non_nullable
as double?,propertyTypes: null == propertyTypes ? _self._propertyTypes : propertyTypes // ignore: cast_nullable_to_non_nullable
as Set<PropertyType>,auctionFrom: freezed == auctionFrom ? _self.auctionFrom : auctionFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,auctionTo: freezed == auctionTo ? _self.auctionTo : auctionTo // ignore: cast_nullable_to_non_nullable
as DateTime?,minEquityPercent: freezed == minEquityPercent ? _self.minEquityPercent : minEquityPercent // ignore: cast_nullable_to_non_nullable
as double?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as SortOption,
  ));
}


}

// dart format on
