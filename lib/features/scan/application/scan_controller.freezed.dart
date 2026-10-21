// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scan_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ScanArea {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanArea);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ScanArea()';
}


}

/// @nodoc
class $ScanAreaCopyWith<$Res>  {
$ScanAreaCopyWith(ScanArea _, $Res Function(ScanArea) __);
}


/// Adds pattern-matching-related methods to [ScanArea].
extension ScanAreaPatterns on ScanArea {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RadiusArea value)?  radius,TResult Function( BoundsArea value)?  bounds,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RadiusArea() when radius != null:
return radius(_that);case BoundsArea() when bounds != null:
return bounds(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RadiusArea value)  radius,required TResult Function( BoundsArea value)  bounds,}){
final _that = this;
switch (_that) {
case RadiusArea():
return radius(_that);case BoundsArea():
return bounds(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RadiusArea value)?  radius,TResult? Function( BoundsArea value)?  bounds,}){
final _that = this;
switch (_that) {
case RadiusArea() when radius != null:
return radius(_that);case BoundsArea() when bounds != null:
return bounds(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( GeoPoint center,  double radiusMiles)?  radius,TResult Function( GeoBounds bounds)?  bounds,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RadiusArea() when radius != null:
return radius(_that.center,_that.radiusMiles);case BoundsArea() when bounds != null:
return bounds(_that.bounds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( GeoPoint center,  double radiusMiles)  radius,required TResult Function( GeoBounds bounds)  bounds,}) {final _that = this;
switch (_that) {
case RadiusArea():
return radius(_that.center,_that.radiusMiles);case BoundsArea():
return bounds(_that.bounds);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( GeoPoint center,  double radiusMiles)?  radius,TResult? Function( GeoBounds bounds)?  bounds,}) {final _that = this;
switch (_that) {
case RadiusArea() when radius != null:
return radius(_that.center,_that.radiusMiles);case BoundsArea() when bounds != null:
return bounds(_that.bounds);case _:
  return null;

}
}

}

/// @nodoc


class RadiusArea extends ScanArea {
  const RadiusArea({required this.center, required this.radiusMiles}): super._();
  

 final  GeoPoint center;
 final  double radiusMiles;

/// Create a copy of ScanArea
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RadiusAreaCopyWith<RadiusArea> get copyWith => _$RadiusAreaCopyWithImpl<RadiusArea>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RadiusArea&&(identical(other.center, center) || other.center == center)&&(identical(other.radiusMiles, radiusMiles) || other.radiusMiles == radiusMiles));
}


@override
int get hashCode {
    return Object.hash(runtimeType,center,radiusMiles);
}

@override
String toString() {
    return 'ScanArea.radius(center: $center, radiusMiles: $radiusMiles)';
}


}

/// @nodoc
abstract mixin class $RadiusAreaCopyWith<$Res> implements $ScanAreaCopyWith<$Res> {
  factory $RadiusAreaCopyWith(RadiusArea value, $Res Function(RadiusArea) _then) = _$RadiusAreaCopyWithImpl;
@useResult
$Res call({
 GeoPoint center, double radiusMiles
});


$GeoPointCopyWith<$Res> get center;

}
/// @nodoc
class _$RadiusAreaCopyWithImpl<$Res>
    implements $RadiusAreaCopyWith<$Res> {
  _$RadiusAreaCopyWithImpl(this._self, this._then);

  final RadiusArea _self;
  final $Res Function(RadiusArea) _then;

/// Create a copy of ScanArea
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? center = null,Object? radiusMiles = null,}) {
  return _then(RadiusArea(
center: null == center ? _self.center : center // ignore: cast_nullable_to_non_nullable
as GeoPoint,radiusMiles: null == radiusMiles ? _self.radiusMiles : radiusMiles // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of ScanArea
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GeoPointCopyWith<$Res> get center {
  
  return $GeoPointCopyWith<$Res>(_self.center, (value) {
    return _then(_self.copyWith(center: value));
  });
}
}

/// @nodoc


class BoundsArea extends ScanArea {
  const BoundsArea({required this.bounds}): super._();
  

 final  GeoBounds bounds;

/// Create a copy of ScanArea
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BoundsAreaCopyWith<BoundsArea> get copyWith => _$BoundsAreaCopyWithImpl<BoundsArea>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BoundsArea&&(identical(other.bounds, bounds) || other.bounds == bounds));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bounds);
}

@override
String toString() {
    return 'ScanArea.bounds(bounds: $bounds)';
}


}

/// @nodoc
abstract mixin class $BoundsAreaCopyWith<$Res> implements $ScanAreaCopyWith<$Res> {
  factory $BoundsAreaCopyWith(BoundsArea value, $Res Function(BoundsArea) _then) = _$BoundsAreaCopyWithImpl;
@useResult
$Res call({
 GeoBounds bounds
});


$GeoBoundsCopyWith<$Res> get bounds;

}
/// @nodoc
class _$BoundsAreaCopyWithImpl<$Res>
    implements $BoundsAreaCopyWith<$Res> {
  _$BoundsAreaCopyWithImpl(this._self, this._then);

  final BoundsArea _self;
  final $Res Function(BoundsArea) _then;

/// Create a copy of ScanArea
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? bounds = null,}) {
  return _then(BoundsArea(
bounds: null == bounds ? _self.bounds : bounds // ignore: cast_nullable_to_non_nullable
as GeoBounds,
  ));
}

/// Create a copy of ScanArea
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GeoBoundsCopyWith<$Res> get bounds {
  
  return $GeoBoundsCopyWith<$Res>(_self.bounds, (value) {
    return _then(_self.copyWith(bounds: value));
  });
}
}

/// @nodoc
mixin _$ScanState {

 ScanStatus get status; List<Property> get results; ScanArea? get area; double get radiusMiles; Object? get error;/// Increments on each completed scan; drives the pin drop animation.
 int get generation; String? get selectedId;
/// Create a copy of ScanState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScanStateCopyWith<ScanState> get copyWith => _$ScanStateCopyWithImpl<ScanState>(this as ScanState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ScanState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanState&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.results, _this.results)&&(identical(other.area, _this.area) || other.area == _this.area)&&(identical(other.radiusMiles, _this.radiusMiles) || other.radiusMiles == _this.radiusMiles)&&const DeepCollectionEquality().equals(other.error, _this.error)&&(identical(other.generation, _this.generation) || other.generation == _this.generation)&&(identical(other.selectedId, _this.selectedId) || other.selectedId == _this.selectedId));
}


@override
int get hashCode {
  final _this = this as ScanState;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.results),_this.area,_this.radiusMiles,const DeepCollectionEquality().hash(_this.error),_this.generation,_this.selectedId);
}

@override
String toString() {
  final _this = this as ScanState;
  return 'ScanState(status: ${_this.status}, results: ${_this.results}, area: ${_this.area}, radiusMiles: ${_this.radiusMiles}, error: ${_this.error}, generation: ${_this.generation}, selectedId: ${_this.selectedId})';
}


}

/// @nodoc
abstract mixin class $ScanStateCopyWith<$Res>  {
  factory $ScanStateCopyWith(ScanState value, $Res Function(ScanState) _then) = _$ScanStateCopyWithImpl;
@useResult
$Res call({
 ScanStatus status, List<Property> results, ScanArea? area, double radiusMiles, Object? error, int generation, String? selectedId
});


$ScanAreaCopyWith<$Res>? get area;

}
/// @nodoc
class _$ScanStateCopyWithImpl<$Res>
    implements $ScanStateCopyWith<$Res> {
  _$ScanStateCopyWithImpl(this._self, this._then);

  final ScanState _self;
  final $Res Function(ScanState) _then;

/// Create a copy of ScanState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? results = null,Object? area = freezed,Object? radiusMiles = null,Object? error = freezed,Object? generation = null,Object? selectedId = freezed,}) {
  return _then(ScanState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ScanStatus,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<Property>,area: freezed == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as ScanArea?,radiusMiles: null == radiusMiles ? _self.radiusMiles : radiusMiles // ignore: cast_nullable_to_non_nullable
as double,error: freezed == error ? _self.error : error ,generation: null == generation ? _self.generation : generation // ignore: cast_nullable_to_non_nullable
as int,selectedId: freezed == selectedId ? _self.selectedId : selectedId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ScanState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScanAreaCopyWith<$Res>? get area {
    if (_self.area == null) {
    return null;
  }

  return $ScanAreaCopyWith<$Res>(_self.area!, (value) {
    return _then(_self.copyWith(area: value));
  });
}
}


/// Adds pattern-matching-related methods to [ScanState].
extension ScanStatePatterns on ScanState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScanState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScanState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScanState value)  $default,){
final _that = this;
switch (_that) {
case _ScanState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScanState value)?  $default,){
final _that = this;
switch (_that) {
case _ScanState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ScanStatus status,  List<Property> results,  ScanArea? area,  double radiusMiles,  Object? error,  int generation,  String? selectedId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScanState() when $default != null:
return $default(_that.status,_that.results,_that.area,_that.radiusMiles,_that.error,_that.generation,_that.selectedId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ScanStatus status,  List<Property> results,  ScanArea? area,  double radiusMiles,  Object? error,  int generation,  String? selectedId)  $default,) {final _that = this;
switch (_that) {
case _ScanState():
return $default(_that.status,_that.results,_that.area,_that.radiusMiles,_that.error,_that.generation,_that.selectedId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ScanStatus status,  List<Property> results,  ScanArea? area,  double radiusMiles,  Object? error,  int generation,  String? selectedId)?  $default,) {final _that = this;
switch (_that) {
case _ScanState() when $default != null:
return $default(_that.status,_that.results,_that.area,_that.radiusMiles,_that.error,_that.generation,_that.selectedId);case _:
  return null;

}
}

}

/// @nodoc


class _ScanState extends ScanState {
  const _ScanState({this.status = ScanStatus.idle,  List<Property> results = const <Property>[], this.area, this.radiusMiles = 5.0, this.error, this.generation = 0, this.selectedId}): _results = results,super._();
  

@override@JsonKey() final  ScanStatus status;
 final  List<Property> _results;
@override@JsonKey() List<Property> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}

@override final  ScanArea? area;
@override@JsonKey() final  double radiusMiles;
@override final  Object? error;
/// Increments on each completed scan; drives the pin drop animation.
@override@JsonKey() final  int generation;
@override final  String? selectedId;

/// Create a copy of ScanState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScanStateCopyWith<_ScanState> get copyWith => __$ScanStateCopyWithImpl<_ScanState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScanState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.results, _results)&&(identical(other.area, area) || other.area == area)&&(identical(other.radiusMiles, radiusMiles) || other.radiusMiles == radiusMiles)&&const DeepCollectionEquality().equals(other.error, error)&&(identical(other.generation, generation) || other.generation == generation)&&(identical(other.selectedId, selectedId) || other.selectedId == selectedId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_results),area,radiusMiles,const DeepCollectionEquality().hash(error),generation,selectedId);
}

@override
String toString() {
    return 'ScanState(status: $status, results: $results, area: $area, radiusMiles: $radiusMiles, error: $error, generation: $generation, selectedId: $selectedId)';
}


}

/// @nodoc
abstract mixin class _$ScanStateCopyWith<$Res> implements $ScanStateCopyWith<$Res> {
  factory _$ScanStateCopyWith(_ScanState value, $Res Function(_ScanState) _then) = __$ScanStateCopyWithImpl;
@override @useResult
$Res call({
 ScanStatus status, List<Property> results, ScanArea? area, double radiusMiles, Object? error, int generation, String? selectedId
});


@override $ScanAreaCopyWith<$Res>? get area;

}
/// @nodoc
class __$ScanStateCopyWithImpl<$Res>
    implements _$ScanStateCopyWith<$Res> {
  __$ScanStateCopyWithImpl(this._self, this._then);

  final _ScanState _self;
  final $Res Function(_ScanState) _then;

/// Create a copy of ScanState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? results = null,Object? area = freezed,Object? radiusMiles = null,Object? error = freezed,Object? generation = null,Object? selectedId = freezed,}) {
  return _then(_ScanState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ScanStatus,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<Property>,area: freezed == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as ScanArea?,radiusMiles: null == radiusMiles ? _self.radiusMiles : radiusMiles // ignore: cast_nullable_to_non_nullable
as double,error: freezed == error ? _self.error : error ,generation: null == generation ? _self.generation : generation // ignore: cast_nullable_to_non_nullable
as int,selectedId: freezed == selectedId ? _self.selectedId : selectedId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ScanState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScanAreaCopyWith<$Res>? get area {
    if (_self.area == null) {
    return null;
  }

  return $ScanAreaCopyWith<$Res>(_self.area!, (value) {
    return _then(_self.copyWith(area: value));
  });
}
}

// dart format on
