// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'property.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Address {

 String get street; String get city; String get state; String get zip; String get county;
/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddressCopyWith<Address> get copyWith => _$AddressCopyWithImpl<Address>(this as Address, _$identity);

  /// Serializes this Address to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Address;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Address&&(identical(other.street, _this.street) || other.street == _this.street)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.zip, _this.zip) || other.zip == _this.zip)&&(identical(other.county, _this.county) || other.county == _this.county));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Address;
  return Object.hash(runtimeType,_this.street,_this.city,_this.state,_this.zip,_this.county);
}

@override
String toString() {
  final _this = this as Address;
  return 'Address(street: ${_this.street}, city: ${_this.city}, state: ${_this.state}, zip: ${_this.zip}, county: ${_this.county})';
}


}

/// @nodoc
abstract mixin class $AddressCopyWith<$Res>  {
  factory $AddressCopyWith(Address value, $Res Function(Address) _then) = _$AddressCopyWithImpl;
@useResult
$Res call({
 String street, String city, String state, String zip, String county
});




}
/// @nodoc
class _$AddressCopyWithImpl<$Res>
    implements $AddressCopyWith<$Res> {
  _$AddressCopyWithImpl(this._self, this._then);

  final Address _self;
  final $Res Function(Address) _then;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? street = null,Object? city = null,Object? state = null,Object? zip = null,Object? county = null,}) {
  return _then(Address(
street: null == street ? _self.street : street // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,zip: null == zip ? _self.zip : zip // ignore: cast_nullable_to_non_nullable
as String,county: null == county ? _self.county : county // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Address].
extension AddressPatterns on Address {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Address value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Address() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Address value)  $default,){
final _that = this;
switch (_that) {
case _Address():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Address value)?  $default,){
final _that = this;
switch (_that) {
case _Address() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String street,  String city,  String state,  String zip,  String county)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Address() when $default != null:
return $default(_that.street,_that.city,_that.state,_that.zip,_that.county);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String street,  String city,  String state,  String zip,  String county)  $default,) {final _that = this;
switch (_that) {
case _Address():
return $default(_that.street,_that.city,_that.state,_that.zip,_that.county);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String street,  String city,  String state,  String zip,  String county)?  $default,) {final _that = this;
switch (_that) {
case _Address() when $default != null:
return $default(_that.street,_that.city,_that.state,_that.zip,_that.county);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Address extends Address {
  const _Address({required this.street, required this.city, required this.state, required this.zip, required this.county}): super._();
  factory _Address.fromJson(Map<String, dynamic> json) => _$AddressFromJson(json);

@override final  String street;
@override final  String city;
@override final  String state;
@override final  String zip;
@override final  String county;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressCopyWith<_Address> get copyWith => __$AddressCopyWithImpl<_Address>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AddressToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Address&&(identical(other.street, street) || other.street == street)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.zip, zip) || other.zip == zip)&&(identical(other.county, county) || other.county == county));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,street,city,state,zip,county);
}

@override
String toString() {
    return 'Address(street: $street, city: $city, state: $state, zip: $zip, county: $county)';
}


}

/// @nodoc
abstract mixin class _$AddressCopyWith<$Res> implements $AddressCopyWith<$Res> {
  factory _$AddressCopyWith(_Address value, $Res Function(_Address) _then) = __$AddressCopyWithImpl;
@override @useResult
$Res call({
 String street, String city, String state, String zip, String county
});




}
/// @nodoc
class __$AddressCopyWithImpl<$Res>
    implements _$AddressCopyWith<$Res> {
  __$AddressCopyWithImpl(this._self, this._then);

  final _Address _self;
  final $Res Function(_Address) _then;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? street = null,Object? city = null,Object? state = null,Object? zip = null,Object? county = null,}) {
  return _then(_Address(
street: null == street ? _self.street : street // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,zip: null == zip ? _self.zip : zip // ignore: cast_nullable_to_non_nullable
as String,county: null == county ? _self.county : county // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$StatusEvent {

 DateTime get date; PropertyStage get stage; String get title;
/// Create a copy of StatusEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatusEventCopyWith<StatusEvent> get copyWith => _$StatusEventCopyWithImpl<StatusEvent>(this as StatusEvent, _$identity);

  /// Serializes this StatusEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StatusEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatusEvent&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.stage, _this.stage) || other.stage == _this.stage)&&(identical(other.title, _this.title) || other.title == _this.title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StatusEvent;
  return Object.hash(runtimeType,_this.date,_this.stage,_this.title);
}

@override
String toString() {
  final _this = this as StatusEvent;
  return 'StatusEvent(date: ${_this.date}, stage: ${_this.stage}, title: ${_this.title})';
}


}

/// @nodoc
abstract mixin class $StatusEventCopyWith<$Res>  {
  factory $StatusEventCopyWith(StatusEvent value, $Res Function(StatusEvent) _then) = _$StatusEventCopyWithImpl;
@useResult
$Res call({
 DateTime date, PropertyStage stage, String title
});




}
/// @nodoc
class _$StatusEventCopyWithImpl<$Res>
    implements $StatusEventCopyWith<$Res> {
  _$StatusEventCopyWithImpl(this._self, this._then);

  final StatusEvent _self;
  final $Res Function(StatusEvent) _then;

/// Create a copy of StatusEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? stage = null,Object? title = null,}) {
  return _then(StatusEvent(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as PropertyStage,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [StatusEvent].
extension StatusEventPatterns on StatusEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatusEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatusEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatusEvent value)  $default,){
final _that = this;
switch (_that) {
case _StatusEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatusEvent value)?  $default,){
final _that = this;
switch (_that) {
case _StatusEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  PropertyStage stage,  String title)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatusEvent() when $default != null:
return $default(_that.date,_that.stage,_that.title);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  PropertyStage stage,  String title)  $default,) {final _that = this;
switch (_that) {
case _StatusEvent():
return $default(_that.date,_that.stage,_that.title);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  PropertyStage stage,  String title)?  $default,) {final _that = this;
switch (_that) {
case _StatusEvent() when $default != null:
return $default(_that.date,_that.stage,_that.title);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatusEvent implements StatusEvent {
  const _StatusEvent({required this.date, required this.stage, required this.title});
  factory _StatusEvent.fromJson(Map<String, dynamic> json) => _$StatusEventFromJson(json);

@override final  DateTime date;
@override final  PropertyStage stage;
@override final  String title;

/// Create a copy of StatusEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatusEventCopyWith<_StatusEvent> get copyWith => __$StatusEventCopyWithImpl<_StatusEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatusEventToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatusEvent&&(identical(other.date, date) || other.date == date)&&(identical(other.stage, stage) || other.stage == stage)&&(identical(other.title, title) || other.title == title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,stage,title);
}

@override
String toString() {
    return 'StatusEvent(date: $date, stage: $stage, title: $title)';
}


}

/// @nodoc
abstract mixin class _$StatusEventCopyWith<$Res> implements $StatusEventCopyWith<$Res> {
  factory _$StatusEventCopyWith(_StatusEvent value, $Res Function(_StatusEvent) _then) = __$StatusEventCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, PropertyStage stage, String title
});




}
/// @nodoc
class __$StatusEventCopyWithImpl<$Res>
    implements _$StatusEventCopyWith<$Res> {
  __$StatusEventCopyWithImpl(this._self, this._then);

  final _StatusEvent _self;
  final $Res Function(_StatusEvent) _then;

/// Create a copy of StatusEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? stage = null,Object? title = null,}) {
  return _then(_StatusEvent(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as PropertyStage,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Property {

 String get id; Address get address; double get lat; double get lng; PropertyStage get stage; int get estimatedValue;/// False when the source does not publish a price or valuation.
 bool get priceAvailable; String? get sourceName; String? get sourceUrl; DateTime? get sourceAsOf; int? get openingBid; int? get listPrice;/// Estimated equity in dollars (value minus debt / bid / ask).
 int? get estimatedEquity; int get beds; double get baths; int? get sqft;/// Lot size in square feet.
 int? get lotSize; int? get yearBuilt; PropertyType get propertyType; String? get apn; String? get lender; String? get trustee; String? get caseNumber; DateTime? get defaultDate; DateTime? get auctionDate; DateTime? get reoDate; List<String> get imageUrls; DateTime get lastUpdated; List<StatusEvent> get statusHistory;
/// Create a copy of Property
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropertyCopyWith<Property> get copyWith => _$PropertyCopyWithImpl<Property>(this as Property, _$identity);

  /// Serializes this Property to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Property;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Property&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lng, _this.lng) || other.lng == _this.lng)&&(identical(other.stage, _this.stage) || other.stage == _this.stage)&&(identical(other.estimatedValue, _this.estimatedValue) || other.estimatedValue == _this.estimatedValue)&&(identical(other.priceAvailable, _this.priceAvailable) || other.priceAvailable == _this.priceAvailable)&&(identical(other.sourceName, _this.sourceName) || other.sourceName == _this.sourceName)&&(identical(other.sourceUrl, _this.sourceUrl) || other.sourceUrl == _this.sourceUrl)&&(identical(other.sourceAsOf, _this.sourceAsOf) || other.sourceAsOf == _this.sourceAsOf)&&(identical(other.openingBid, _this.openingBid) || other.openingBid == _this.openingBid)&&(identical(other.listPrice, _this.listPrice) || other.listPrice == _this.listPrice)&&(identical(other.estimatedEquity, _this.estimatedEquity) || other.estimatedEquity == _this.estimatedEquity)&&(identical(other.beds, _this.beds) || other.beds == _this.beds)&&(identical(other.baths, _this.baths) || other.baths == _this.baths)&&(identical(other.sqft, _this.sqft) || other.sqft == _this.sqft)&&(identical(other.lotSize, _this.lotSize) || other.lotSize == _this.lotSize)&&(identical(other.yearBuilt, _this.yearBuilt) || other.yearBuilt == _this.yearBuilt)&&(identical(other.propertyType, _this.propertyType) || other.propertyType == _this.propertyType)&&(identical(other.apn, _this.apn) || other.apn == _this.apn)&&(identical(other.lender, _this.lender) || other.lender == _this.lender)&&(identical(other.trustee, _this.trustee) || other.trustee == _this.trustee)&&(identical(other.caseNumber, _this.caseNumber) || other.caseNumber == _this.caseNumber)&&(identical(other.defaultDate, _this.defaultDate) || other.defaultDate == _this.defaultDate)&&(identical(other.auctionDate, _this.auctionDate) || other.auctionDate == _this.auctionDate)&&(identical(other.reoDate, _this.reoDate) || other.reoDate == _this.reoDate)&&const DeepCollectionEquality().equals(other.imageUrls, _this.imageUrls)&&(identical(other.lastUpdated, _this.lastUpdated) || other.lastUpdated == _this.lastUpdated)&&const DeepCollectionEquality().equals(other.statusHistory, _this.statusHistory));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Property;
  return Object.hashAll([runtimeType,_this.id,_this.address,_this.lat,_this.lng,_this.stage,_this.estimatedValue,_this.priceAvailable,_this.sourceName,_this.sourceUrl,_this.sourceAsOf,_this.openingBid,_this.listPrice,_this.estimatedEquity,_this.beds,_this.baths,_this.sqft,_this.lotSize,_this.yearBuilt,_this.propertyType,_this.apn,_this.lender,_this.trustee,_this.caseNumber,_this.defaultDate,_this.auctionDate,_this.reoDate,const DeepCollectionEquality().hash(_this.imageUrls),_this.lastUpdated,const DeepCollectionEquality().hash(_this.statusHistory)]);
}

@override
String toString() {
  final _this = this as Property;
  return 'Property(id: ${_this.id}, address: ${_this.address}, lat: ${_this.lat}, lng: ${_this.lng}, stage: ${_this.stage}, estimatedValue: ${_this.estimatedValue}, priceAvailable: ${_this.priceAvailable}, sourceName: ${_this.sourceName}, sourceUrl: ${_this.sourceUrl}, sourceAsOf: ${_this.sourceAsOf}, openingBid: ${_this.openingBid}, listPrice: ${_this.listPrice}, estimatedEquity: ${_this.estimatedEquity}, beds: ${_this.beds}, baths: ${_this.baths}, sqft: ${_this.sqft}, lotSize: ${_this.lotSize}, yearBuilt: ${_this.yearBuilt}, propertyType: ${_this.propertyType}, apn: ${_this.apn}, lender: ${_this.lender}, trustee: ${_this.trustee}, caseNumber: ${_this.caseNumber}, defaultDate: ${_this.defaultDate}, auctionDate: ${_this.auctionDate}, reoDate: ${_this.reoDate}, imageUrls: ${_this.imageUrls}, lastUpdated: ${_this.lastUpdated}, statusHistory: ${_this.statusHistory})';
}


}

/// @nodoc
abstract mixin class $PropertyCopyWith<$Res>  {
  factory $PropertyCopyWith(Property value, $Res Function(Property) _then) = _$PropertyCopyWithImpl;
@useResult
$Res call({
 String id, Address address, double lat, double lng, PropertyStage stage, int estimatedValue, bool priceAvailable, String? sourceName, String? sourceUrl, DateTime? sourceAsOf, int? openingBid, int? listPrice, int? estimatedEquity, int beds, double baths, int? sqft, int? lotSize, int? yearBuilt, PropertyType propertyType, String? apn, String? lender, String? trustee, String? caseNumber, DateTime? defaultDate, DateTime? auctionDate, DateTime? reoDate, List<String> imageUrls, DateTime lastUpdated, List<StatusEvent> statusHistory
});


$AddressCopyWith<$Res> get address;

}
/// @nodoc
class _$PropertyCopyWithImpl<$Res>
    implements $PropertyCopyWith<$Res> {
  _$PropertyCopyWithImpl(this._self, this._then);

  final Property _self;
  final $Res Function(Property) _then;

/// Create a copy of Property
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? address = null,Object? lat = null,Object? lng = null,Object? stage = null,Object? estimatedValue = null,Object? priceAvailable = null,Object? sourceName = freezed,Object? sourceUrl = freezed,Object? sourceAsOf = freezed,Object? openingBid = freezed,Object? listPrice = freezed,Object? estimatedEquity = freezed,Object? beds = null,Object? baths = null,Object? sqft = freezed,Object? lotSize = freezed,Object? yearBuilt = freezed,Object? propertyType = null,Object? apn = freezed,Object? lender = freezed,Object? trustee = freezed,Object? caseNumber = freezed,Object? defaultDate = freezed,Object? auctionDate = freezed,Object? reoDate = freezed,Object? imageUrls = null,Object? lastUpdated = null,Object? statusHistory = null,}) {
  return _then(Property(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as Address,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as PropertyStage,estimatedValue: null == estimatedValue ? _self.estimatedValue : estimatedValue // ignore: cast_nullable_to_non_nullable
as int,priceAvailable: null == priceAvailable ? _self.priceAvailable : priceAvailable // ignore: cast_nullable_to_non_nullable
as bool,sourceName: freezed == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String?,sourceUrl: freezed == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String?,sourceAsOf: freezed == sourceAsOf ? _self.sourceAsOf : sourceAsOf // ignore: cast_nullable_to_non_nullable
as DateTime?,openingBid: freezed == openingBid ? _self.openingBid : openingBid // ignore: cast_nullable_to_non_nullable
as int?,listPrice: freezed == listPrice ? _self.listPrice : listPrice // ignore: cast_nullable_to_non_nullable
as int?,estimatedEquity: freezed == estimatedEquity ? _self.estimatedEquity : estimatedEquity // ignore: cast_nullable_to_non_nullable
as int?,beds: null == beds ? _self.beds : beds // ignore: cast_nullable_to_non_nullable
as int,baths: null == baths ? _self.baths : baths // ignore: cast_nullable_to_non_nullable
as double,sqft: freezed == sqft ? _self.sqft : sqft // ignore: cast_nullable_to_non_nullable
as int?,lotSize: freezed == lotSize ? _self.lotSize : lotSize // ignore: cast_nullable_to_non_nullable
as int?,yearBuilt: freezed == yearBuilt ? _self.yearBuilt : yearBuilt // ignore: cast_nullable_to_non_nullable
as int?,propertyType: null == propertyType ? _self.propertyType : propertyType // ignore: cast_nullable_to_non_nullable
as PropertyType,apn: freezed == apn ? _self.apn : apn // ignore: cast_nullable_to_non_nullable
as String?,lender: freezed == lender ? _self.lender : lender // ignore: cast_nullable_to_non_nullable
as String?,trustee: freezed == trustee ? _self.trustee : trustee // ignore: cast_nullable_to_non_nullable
as String?,caseNumber: freezed == caseNumber ? _self.caseNumber : caseNumber // ignore: cast_nullable_to_non_nullable
as String?,defaultDate: freezed == defaultDate ? _self.defaultDate : defaultDate // ignore: cast_nullable_to_non_nullable
as DateTime?,auctionDate: freezed == auctionDate ? _self.auctionDate : auctionDate // ignore: cast_nullable_to_non_nullable
as DateTime?,reoDate: freezed == reoDate ? _self.reoDate : reoDate // ignore: cast_nullable_to_non_nullable
as DateTime?,imageUrls: null == imageUrls ? _self.imageUrls : imageUrls // ignore: cast_nullable_to_non_nullable
as List<String>,lastUpdated: null == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as DateTime,statusHistory: null == statusHistory ? _self.statusHistory : statusHistory // ignore: cast_nullable_to_non_nullable
as List<StatusEvent>,
  ));
}
/// Create a copy of Property
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressCopyWith<$Res> get address {
  
  return $AddressCopyWith<$Res>(_self.address, (value) {
    return _then(_self.copyWith(address: value));
  });
}
}


/// Adds pattern-matching-related methods to [Property].
extension PropertyPatterns on Property {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Property value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Property() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Property value)  $default,){
final _that = this;
switch (_that) {
case _Property():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Property value)?  $default,){
final _that = this;
switch (_that) {
case _Property() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  Address address,  double lat,  double lng,  PropertyStage stage,  int estimatedValue,  bool priceAvailable,  String? sourceName,  String? sourceUrl,  DateTime? sourceAsOf,  int? openingBid,  int? listPrice,  int? estimatedEquity,  int beds,  double baths,  int? sqft,  int? lotSize,  int? yearBuilt,  PropertyType propertyType,  String? apn,  String? lender,  String? trustee,  String? caseNumber,  DateTime? defaultDate,  DateTime? auctionDate,  DateTime? reoDate,  List<String> imageUrls,  DateTime lastUpdated,  List<StatusEvent> statusHistory)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Property() when $default != null:
return $default(_that.id,_that.address,_that.lat,_that.lng,_that.stage,_that.estimatedValue,_that.priceAvailable,_that.sourceName,_that.sourceUrl,_that.sourceAsOf,_that.openingBid,_that.listPrice,_that.estimatedEquity,_that.beds,_that.baths,_that.sqft,_that.lotSize,_that.yearBuilt,_that.propertyType,_that.apn,_that.lender,_that.trustee,_that.caseNumber,_that.defaultDate,_that.auctionDate,_that.reoDate,_that.imageUrls,_that.lastUpdated,_that.statusHistory);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  Address address,  double lat,  double lng,  PropertyStage stage,  int estimatedValue,  bool priceAvailable,  String? sourceName,  String? sourceUrl,  DateTime? sourceAsOf,  int? openingBid,  int? listPrice,  int? estimatedEquity,  int beds,  double baths,  int? sqft,  int? lotSize,  int? yearBuilt,  PropertyType propertyType,  String? apn,  String? lender,  String? trustee,  String? caseNumber,  DateTime? defaultDate,  DateTime? auctionDate,  DateTime? reoDate,  List<String> imageUrls,  DateTime lastUpdated,  List<StatusEvent> statusHistory)  $default,) {final _that = this;
switch (_that) {
case _Property():
return $default(_that.id,_that.address,_that.lat,_that.lng,_that.stage,_that.estimatedValue,_that.priceAvailable,_that.sourceName,_that.sourceUrl,_that.sourceAsOf,_that.openingBid,_that.listPrice,_that.estimatedEquity,_that.beds,_that.baths,_that.sqft,_that.lotSize,_that.yearBuilt,_that.propertyType,_that.apn,_that.lender,_that.trustee,_that.caseNumber,_that.defaultDate,_that.auctionDate,_that.reoDate,_that.imageUrls,_that.lastUpdated,_that.statusHistory);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  Address address,  double lat,  double lng,  PropertyStage stage,  int estimatedValue,  bool priceAvailable,  String? sourceName,  String? sourceUrl,  DateTime? sourceAsOf,  int? openingBid,  int? listPrice,  int? estimatedEquity,  int beds,  double baths,  int? sqft,  int? lotSize,  int? yearBuilt,  PropertyType propertyType,  String? apn,  String? lender,  String? trustee,  String? caseNumber,  DateTime? defaultDate,  DateTime? auctionDate,  DateTime? reoDate,  List<String> imageUrls,  DateTime lastUpdated,  List<StatusEvent> statusHistory)?  $default,) {final _that = this;
switch (_that) {
case _Property() when $default != null:
return $default(_that.id,_that.address,_that.lat,_that.lng,_that.stage,_that.estimatedValue,_that.priceAvailable,_that.sourceName,_that.sourceUrl,_that.sourceAsOf,_that.openingBid,_that.listPrice,_that.estimatedEquity,_that.beds,_that.baths,_that.sqft,_that.lotSize,_that.yearBuilt,_that.propertyType,_that.apn,_that.lender,_that.trustee,_that.caseNumber,_that.defaultDate,_that.auctionDate,_that.reoDate,_that.imageUrls,_that.lastUpdated,_that.statusHistory);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Property extends Property {
  const _Property({required this.id, required this.address, required this.lat, required this.lng, required this.stage, required this.estimatedValue, this.priceAvailable = true, this.sourceName, this.sourceUrl, this.sourceAsOf, this.openingBid, this.listPrice, this.estimatedEquity, this.beds = 0, this.baths = 0, this.sqft, this.lotSize, this.yearBuilt, this.propertyType = PropertyType.singleFamily, this.apn, this.lender, this.trustee, this.caseNumber, this.defaultDate, this.auctionDate, this.reoDate,  List<String> imageUrls = const <String>[], required this.lastUpdated,  List<StatusEvent> statusHistory = const <StatusEvent>[]}): _imageUrls = imageUrls,_statusHistory = statusHistory,super._();
  factory _Property.fromJson(Map<String, dynamic> json) => _$PropertyFromJson(json);

@override final  String id;
@override final  Address address;
@override final  double lat;
@override final  double lng;
@override final  PropertyStage stage;
@override final  int estimatedValue;
/// False when the source does not publish a price or valuation.
@override@JsonKey() final  bool priceAvailable;
@override final  String? sourceName;
@override final  String? sourceUrl;
@override final  DateTime? sourceAsOf;
@override final  int? openingBid;
@override final  int? listPrice;
/// Estimated equity in dollars (value minus debt / bid / ask).
@override final  int? estimatedEquity;
@override@JsonKey() final  int beds;
@override@JsonKey() final  double baths;
@override final  int? sqft;
/// Lot size in square feet.
@override final  int? lotSize;
@override final  int? yearBuilt;
@override@JsonKey() final  PropertyType propertyType;
@override final  String? apn;
@override final  String? lender;
@override final  String? trustee;
@override final  String? caseNumber;
@override final  DateTime? defaultDate;
@override final  DateTime? auctionDate;
@override final  DateTime? reoDate;
 final  List<String> _imageUrls;
@override@JsonKey() List<String> get imageUrls {
  if (_imageUrls is EqualUnmodifiableListView) return _imageUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_imageUrls);
}

@override final  DateTime lastUpdated;
 final  List<StatusEvent> _statusHistory;
@override@JsonKey() List<StatusEvent> get statusHistory {
  if (_statusHistory is EqualUnmodifiableListView) return _statusHistory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_statusHistory);
}


/// Create a copy of Property
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PropertyCopyWith<_Property> get copyWith => __$PropertyCopyWithImpl<_Property>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PropertyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Property&&(identical(other.id, id) || other.id == id)&&(identical(other.address, address) || other.address == address)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng)&&(identical(other.stage, stage) || other.stage == stage)&&(identical(other.estimatedValue, estimatedValue) || other.estimatedValue == estimatedValue)&&(identical(other.priceAvailable, priceAvailable) || other.priceAvailable == priceAvailable)&&(identical(other.sourceName, sourceName) || other.sourceName == sourceName)&&(identical(other.sourceUrl, sourceUrl) || other.sourceUrl == sourceUrl)&&(identical(other.sourceAsOf, sourceAsOf) || other.sourceAsOf == sourceAsOf)&&(identical(other.openingBid, openingBid) || other.openingBid == openingBid)&&(identical(other.listPrice, listPrice) || other.listPrice == listPrice)&&(identical(other.estimatedEquity, estimatedEquity) || other.estimatedEquity == estimatedEquity)&&(identical(other.beds, beds) || other.beds == beds)&&(identical(other.baths, baths) || other.baths == baths)&&(identical(other.sqft, sqft) || other.sqft == sqft)&&(identical(other.lotSize, lotSize) || other.lotSize == lotSize)&&(identical(other.yearBuilt, yearBuilt) || other.yearBuilt == yearBuilt)&&(identical(other.propertyType, propertyType) || other.propertyType == propertyType)&&(identical(other.apn, apn) || other.apn == apn)&&(identical(other.lender, lender) || other.lender == lender)&&(identical(other.trustee, trustee) || other.trustee == trustee)&&(identical(other.caseNumber, caseNumber) || other.caseNumber == caseNumber)&&(identical(other.defaultDate, defaultDate) || other.defaultDate == defaultDate)&&(identical(other.auctionDate, auctionDate) || other.auctionDate == auctionDate)&&(identical(other.reoDate, reoDate) || other.reoDate == reoDate)&&const DeepCollectionEquality().equals(other.imageUrls, _imageUrls)&&(identical(other.lastUpdated, lastUpdated) || other.lastUpdated == lastUpdated)&&const DeepCollectionEquality().equals(other.statusHistory, _statusHistory));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,address,lat,lng,stage,estimatedValue,priceAvailable,sourceName,sourceUrl,sourceAsOf,openingBid,listPrice,estimatedEquity,beds,baths,sqft,lotSize,yearBuilt,propertyType,apn,lender,trustee,caseNumber,defaultDate,auctionDate,reoDate,const DeepCollectionEquality().hash(_imageUrls),lastUpdated,const DeepCollectionEquality().hash(_statusHistory)]);
}

@override
String toString() {
    return 'Property(id: $id, address: $address, lat: $lat, lng: $lng, stage: $stage, estimatedValue: $estimatedValue, priceAvailable: $priceAvailable, sourceName: $sourceName, sourceUrl: $sourceUrl, sourceAsOf: $sourceAsOf, openingBid: $openingBid, listPrice: $listPrice, estimatedEquity: $estimatedEquity, beds: $beds, baths: $baths, sqft: $sqft, lotSize: $lotSize, yearBuilt: $yearBuilt, propertyType: $propertyType, apn: $apn, lender: $lender, trustee: $trustee, caseNumber: $caseNumber, defaultDate: $defaultDate, auctionDate: $auctionDate, reoDate: $reoDate, imageUrls: $imageUrls, lastUpdated: $lastUpdated, statusHistory: $statusHistory)';
}


}

/// @nodoc
abstract mixin class _$PropertyCopyWith<$Res> implements $PropertyCopyWith<$Res> {
  factory _$PropertyCopyWith(_Property value, $Res Function(_Property) _then) = __$PropertyCopyWithImpl;
@override @useResult
$Res call({
 String id, Address address, double lat, double lng, PropertyStage stage, int estimatedValue, bool priceAvailable, String? sourceName, String? sourceUrl, DateTime? sourceAsOf, int? openingBid, int? listPrice, int? estimatedEquity, int beds, double baths, int? sqft, int? lotSize, int? yearBuilt, PropertyType propertyType, String? apn, String? lender, String? trustee, String? caseNumber, DateTime? defaultDate, DateTime? auctionDate, DateTime? reoDate, List<String> imageUrls, DateTime lastUpdated, List<StatusEvent> statusHistory
});


@override $AddressCopyWith<$Res> get address;

}
/// @nodoc
class __$PropertyCopyWithImpl<$Res>
    implements _$PropertyCopyWith<$Res> {
  __$PropertyCopyWithImpl(this._self, this._then);

  final _Property _self;
  final $Res Function(_Property) _then;

/// Create a copy of Property
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? address = null,Object? lat = null,Object? lng = null,Object? stage = null,Object? estimatedValue = null,Object? priceAvailable = null,Object? sourceName = freezed,Object? sourceUrl = freezed,Object? sourceAsOf = freezed,Object? openingBid = freezed,Object? listPrice = freezed,Object? estimatedEquity = freezed,Object? beds = null,Object? baths = null,Object? sqft = freezed,Object? lotSize = freezed,Object? yearBuilt = freezed,Object? propertyType = null,Object? apn = freezed,Object? lender = freezed,Object? trustee = freezed,Object? caseNumber = freezed,Object? defaultDate = freezed,Object? auctionDate = freezed,Object? reoDate = freezed,Object? imageUrls = null,Object? lastUpdated = null,Object? statusHistory = null,}) {
  return _then(_Property(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as Address,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as PropertyStage,estimatedValue: null == estimatedValue ? _self.estimatedValue : estimatedValue // ignore: cast_nullable_to_non_nullable
as int,priceAvailable: null == priceAvailable ? _self.priceAvailable : priceAvailable // ignore: cast_nullable_to_non_nullable
as bool,sourceName: freezed == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String?,sourceUrl: freezed == sourceUrl ? _self.sourceUrl : sourceUrl // ignore: cast_nullable_to_non_nullable
as String?,sourceAsOf: freezed == sourceAsOf ? _self.sourceAsOf : sourceAsOf // ignore: cast_nullable_to_non_nullable
as DateTime?,openingBid: freezed == openingBid ? _self.openingBid : openingBid // ignore: cast_nullable_to_non_nullable
as int?,listPrice: freezed == listPrice ? _self.listPrice : listPrice // ignore: cast_nullable_to_non_nullable
as int?,estimatedEquity: freezed == estimatedEquity ? _self.estimatedEquity : estimatedEquity // ignore: cast_nullable_to_non_nullable
as int?,beds: null == beds ? _self.beds : beds // ignore: cast_nullable_to_non_nullable
as int,baths: null == baths ? _self.baths : baths // ignore: cast_nullable_to_non_nullable
as double,sqft: freezed == sqft ? _self.sqft : sqft // ignore: cast_nullable_to_non_nullable
as int?,lotSize: freezed == lotSize ? _self.lotSize : lotSize // ignore: cast_nullable_to_non_nullable
as int?,yearBuilt: freezed == yearBuilt ? _self.yearBuilt : yearBuilt // ignore: cast_nullable_to_non_nullable
as int?,propertyType: null == propertyType ? _self.propertyType : propertyType // ignore: cast_nullable_to_non_nullable
as PropertyType,apn: freezed == apn ? _self.apn : apn // ignore: cast_nullable_to_non_nullable
as String?,lender: freezed == lender ? _self.lender : lender // ignore: cast_nullable_to_non_nullable
as String?,trustee: freezed == trustee ? _self.trustee : trustee // ignore: cast_nullable_to_non_nullable
as String?,caseNumber: freezed == caseNumber ? _self.caseNumber : caseNumber // ignore: cast_nullable_to_non_nullable
as String?,defaultDate: freezed == defaultDate ? _self.defaultDate : defaultDate // ignore: cast_nullable_to_non_nullable
as DateTime?,auctionDate: freezed == auctionDate ? _self.auctionDate : auctionDate // ignore: cast_nullable_to_non_nullable
as DateTime?,reoDate: freezed == reoDate ? _self.reoDate : reoDate // ignore: cast_nullable_to_non_nullable
as DateTime?,imageUrls: null == imageUrls ? _self._imageUrls : imageUrls // ignore: cast_nullable_to_non_nullable
as List<String>,lastUpdated: null == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as DateTime,statusHistory: null == statusHistory ? _self._statusHistory : statusHistory // ignore: cast_nullable_to_non_nullable
as List<StatusEvent>,
  ));
}

/// Create a copy of Property
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressCopyWith<$Res> get address {
  
  return $AddressCopyWith<$Res>(_self.address, (value) {
    return _then(_self.copyWith(address: value));
  });
}
}

// dart format on
