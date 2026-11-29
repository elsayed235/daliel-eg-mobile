// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'real_state_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RealStateModel _$RealStateModelFromJson(Map<String, dynamic> json) {
  return _RealStateModel.fromJson(json);
}

/// @nodoc
mixin _$RealStateModel {
  String get id => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;
  String? get desc => throw _privateConstructorUsedError;
  int get type => throw _privateConstructorUsedError;
  String get date => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String? get lat => throw _privateConstructorUsedError;
  String? get lng => throw _privateConstructorUsedError;
  double get distance => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  String? get phoneNumber => throw _privateConstructorUsedError;
  bool get isFurnishedApartment => throw _privateConstructorUsedError;

  /// Asking price. A property ad without one is not usable, so the server
  /// now carries it; null means the seller left it blank.
  num? get price => throw _privateConstructorUsedError;

  /// Area in square metres.
  int? get area => throw _privateConstructorUsedError;
  int? get rooms => throw _privateConstructorUsedError;
  int? get bathrooms => throw _privateConstructorUsedError;
  int? get floor => throw _privateConstructorUsedError;
  List<ImageModel> get images => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RealStateModelCopyWith<RealStateModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RealStateModelCopyWith<$Res> {
  factory $RealStateModelCopyWith(
          RealStateModel value, $Res Function(RealStateModel) then) =
      _$RealStateModelCopyWithImpl<$Res, RealStateModel>;
  @useResult
  $Res call(
      {String id,
      String? title,
      String? desc,
      int type,
      String date,
      bool isActive,
      String userId,
      String? lat,
      String? lng,
      double distance,
      String? location,
      String? phoneNumber,
      bool isFurnishedApartment,
      num? price,
      int? area,
      int? rooms,
      int? bathrooms,
      int? floor,
      List<ImageModel> images});
}

/// @nodoc
class _$RealStateModelCopyWithImpl<$Res, $Val extends RealStateModel>
    implements $RealStateModelCopyWith<$Res> {
  _$RealStateModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = freezed,
    Object? desc = freezed,
    Object? type = null,
    Object? date = null,
    Object? isActive = null,
    Object? userId = null,
    Object? lat = freezed,
    Object? lng = freezed,
    Object? distance = null,
    Object? location = freezed,
    Object? phoneNumber = freezed,
    Object? isFurnishedApartment = null,
    Object? price = freezed,
    Object? area = freezed,
    Object? rooms = freezed,
    Object? bathrooms = freezed,
    Object? floor = freezed,
    Object? images = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      desc: freezed == desc
          ? _value.desc
          : desc // ignore: cast_nullable_to_non_nullable
              as String?,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as int,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      lat: freezed == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as String?,
      lng: freezed == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as String?,
      distance: null == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      isFurnishedApartment: null == isFurnishedApartment
          ? _value.isFurnishedApartment
          : isFurnishedApartment // ignore: cast_nullable_to_non_nullable
              as bool,
      price: freezed == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as num?,
      area: freezed == area
          ? _value.area
          : area // ignore: cast_nullable_to_non_nullable
              as int?,
      rooms: freezed == rooms
          ? _value.rooms
          : rooms // ignore: cast_nullable_to_non_nullable
              as int?,
      bathrooms: freezed == bathrooms
          ? _value.bathrooms
          : bathrooms // ignore: cast_nullable_to_non_nullable
              as int?,
      floor: freezed == floor
          ? _value.floor
          : floor // ignore: cast_nullable_to_non_nullable
              as int?,
      images: null == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<ImageModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RealStateModelImplCopyWith<$Res>
    implements $RealStateModelCopyWith<$Res> {
  factory _$$RealStateModelImplCopyWith(_$RealStateModelImpl value,
          $Res Function(_$RealStateModelImpl) then) =
      __$$RealStateModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String? title,
      String? desc,
      int type,
      String date,
      bool isActive,
      String userId,
      String? lat,
      String? lng,
      double distance,
      String? location,
      String? phoneNumber,
      bool isFurnishedApartment,
      num? price,
      int? area,
      int? rooms,
      int? bathrooms,
      int? floor,
      List<ImageModel> images});
}

/// @nodoc
class __$$RealStateModelImplCopyWithImpl<$Res>
    extends _$RealStateModelCopyWithImpl<$Res, _$RealStateModelImpl>
    implements _$$RealStateModelImplCopyWith<$Res> {
  __$$RealStateModelImplCopyWithImpl(
      _$RealStateModelImpl _value, $Res Function(_$RealStateModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = freezed,
    Object? desc = freezed,
    Object? type = null,
    Object? date = null,
    Object? isActive = null,
    Object? userId = null,
    Object? lat = freezed,
    Object? lng = freezed,
    Object? distance = null,
    Object? location = freezed,
    Object? phoneNumber = freezed,
    Object? isFurnishedApartment = null,
    Object? price = freezed,
    Object? area = freezed,
    Object? rooms = freezed,
    Object? bathrooms = freezed,
    Object? floor = freezed,
    Object? images = null,
  }) {
    return _then(_$RealStateModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      desc: freezed == desc
          ? _value.desc
          : desc // ignore: cast_nullable_to_non_nullable
              as String?,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as int,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      lat: freezed == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as String?,
      lng: freezed == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as String?,
      distance: null == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as double,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      isFurnishedApartment: null == isFurnishedApartment
          ? _value.isFurnishedApartment
          : isFurnishedApartment // ignore: cast_nullable_to_non_nullable
              as bool,
      price: freezed == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as num?,
      area: freezed == area
          ? _value.area
          : area // ignore: cast_nullable_to_non_nullable
              as int?,
      rooms: freezed == rooms
          ? _value.rooms
          : rooms // ignore: cast_nullable_to_non_nullable
              as int?,
      bathrooms: freezed == bathrooms
          ? _value.bathrooms
          : bathrooms // ignore: cast_nullable_to_non_nullable
              as int?,
      floor: freezed == floor
          ? _value.floor
          : floor // ignore: cast_nullable_to_non_nullable
              as int?,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<ImageModel>,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$RealStateModelImpl extends _RealStateModel {
  _$RealStateModelImpl(
      {required this.id,
      this.title,
      this.desc,
      required this.type,
      required this.date,
      required this.isActive,
      required this.userId,
      this.lat,
      this.lng,
      required this.distance,
      this.location,
      this.phoneNumber,
      required this.isFurnishedApartment,
      this.price,
      this.area,
      this.rooms,
      this.bathrooms,
      this.floor,
      required final List<ImageModel> images})
      : _images = images,
        super._();

  factory _$RealStateModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RealStateModelImplFromJson(json);

  @override
  final String id;
  @override
  final String? title;
  @override
  final String? desc;
  @override
  final int type;
  @override
  final String date;
  @override
  final bool isActive;
  @override
  final String userId;
  @override
  final String? lat;
  @override
  final String? lng;
  @override
  final double distance;
  @override
  final String? location;
  @override
  final String? phoneNumber;
  @override
  final bool isFurnishedApartment;

  /// Asking price. A property ad without one is not usable, so the server
  /// now carries it; null means the seller left it blank.
  @override
  final num? price;

  /// Area in square metres.
  @override
  final int? area;
  @override
  final int? rooms;
  @override
  final int? bathrooms;
  @override
  final int? floor;
  final List<ImageModel> _images;
  @override
  List<ImageModel> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  String toString() {
    return 'RealStateModel(id: $id, title: $title, desc: $desc, type: $type, date: $date, isActive: $isActive, userId: $userId, lat: $lat, lng: $lng, distance: $distance, location: $location, phoneNumber: $phoneNumber, isFurnishedApartment: $isFurnishedApartment, price: $price, area: $area, rooms: $rooms, bathrooms: $bathrooms, floor: $floor, images: $images)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RealStateModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.desc, desc) || other.desc == desc) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.lat, lat) || other.lat == lat) &&
            (identical(other.lng, lng) || other.lng == lng) &&
            (identical(other.distance, distance) ||
                other.distance == distance) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.isFurnishedApartment, isFurnishedApartment) ||
                other.isFurnishedApartment == isFurnishedApartment) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.area, area) || other.area == area) &&
            (identical(other.rooms, rooms) || other.rooms == rooms) &&
            (identical(other.bathrooms, bathrooms) ||
                other.bathrooms == bathrooms) &&
            (identical(other.floor, floor) || other.floor == floor) &&
            const DeepCollectionEquality().equals(other._images, _images));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        title,
        desc,
        type,
        date,
        isActive,
        userId,
        lat,
        lng,
        distance,
        location,
        phoneNumber,
        isFurnishedApartment,
        price,
        area,
        rooms,
        bathrooms,
        floor,
        const DeepCollectionEquality().hash(_images)
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RealStateModelImplCopyWith<_$RealStateModelImpl> get copyWith =>
      __$$RealStateModelImplCopyWithImpl<_$RealStateModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RealStateModelImplToJson(
      this,
    );
  }
}

abstract class _RealStateModel extends RealStateModel {
  factory _RealStateModel(
      {required final String id,
      final String? title,
      final String? desc,
      required final int type,
      required final String date,
      required final bool isActive,
      required final String userId,
      final String? lat,
      final String? lng,
      required final double distance,
      final String? location,
      final String? phoneNumber,
      required final bool isFurnishedApartment,
      final num? price,
      final int? area,
      final int? rooms,
      final int? bathrooms,
      final int? floor,
      required final List<ImageModel> images}) = _$RealStateModelImpl;
  _RealStateModel._() : super._();

  factory _RealStateModel.fromJson(Map<String, dynamic> json) =
      _$RealStateModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get title;
  @override
  String? get desc;
  @override
  int get type;
  @override
  String get date;
  @override
  bool get isActive;
  @override
  String get userId;
  @override
  String? get lat;
  @override
  String? get lng;
  @override
  double get distance;
  @override
  String? get location;
  @override
  String? get phoneNumber;
  @override
  bool get isFurnishedApartment;
  @override

  /// Asking price. A property ad without one is not usable, so the server
  /// now carries it; null means the seller left it blank.
  num? get price;
  @override

  /// Area in square metres.
  int? get area;
  @override
  int? get rooms;
  @override
  int? get bathrooms;
  @override
  int? get floor;
  @override
  List<ImageModel> get images;
  @override
  @JsonKey(ignore: true)
  _$$RealStateModelImplCopyWith<_$RealStateModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
