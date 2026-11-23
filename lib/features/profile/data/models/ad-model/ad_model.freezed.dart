// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ad_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AdModel _$AdModelFromJson(Map<String, dynamic> json) {
  return _AdModel.fromJson(json);
}

/// @nodoc
mixin _$AdModel {
  int get id => throw _privateConstructorUsedError;
  String? get img => throw _privateConstructorUsedError;
  String? get url => throw _privateConstructorUsedError;
  PlaceModel? get place => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AdModelCopyWith<AdModel> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdModelCopyWith<$Res> {
  factory $AdModelCopyWith(AdModel value, $Res Function(AdModel) then) =
      _$AdModelCopyWithImpl<$Res, AdModel>;
  @useResult
  $Res call({int id, String? img, String? url, PlaceModel? place});

  $PlaceModelCopyWith<$Res>? get place;
}

/// @nodoc
class _$AdModelCopyWithImpl<$Res, $Val extends AdModel>
    implements $AdModelCopyWith<$Res> {
  _$AdModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? img = freezed,
    Object? url = freezed,
    Object? place = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      img: freezed == img
          ? _value.img
          : img // ignore: cast_nullable_to_non_nullable
              as String?,
      url: freezed == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String?,
      place: freezed == place
          ? _value.place
          : place // ignore: cast_nullable_to_non_nullable
              as PlaceModel?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PlaceModelCopyWith<$Res>? get place {
    if (_value.place == null) {
      return null;
    }

    return $PlaceModelCopyWith<$Res>(_value.place!, (value) {
      return _then(_value.copyWith(place: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AdModelImplCopyWith<$Res> implements $AdModelCopyWith<$Res> {
  factory _$$AdModelImplCopyWith(
          _$AdModelImpl value, $Res Function(_$AdModelImpl) then) =
      __$$AdModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String? img, String? url, PlaceModel? place});

  @override
  $PlaceModelCopyWith<$Res>? get place;
}

/// @nodoc
class __$$AdModelImplCopyWithImpl<$Res>
    extends _$AdModelCopyWithImpl<$Res, _$AdModelImpl>
    implements _$$AdModelImplCopyWith<$Res> {
  __$$AdModelImplCopyWithImpl(
      _$AdModelImpl _value, $Res Function(_$AdModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? img = freezed,
    Object? url = freezed,
    Object? place = freezed,
  }) {
    return _then(_$AdModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      img: freezed == img
          ? _value.img
          : img // ignore: cast_nullable_to_non_nullable
              as String?,
      url: freezed == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String?,
      place: freezed == place
          ? _value.place
          : place // ignore: cast_nullable_to_non_nullable
              as PlaceModel?,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$AdModelImpl extends _AdModel {
  _$AdModelImpl({required this.id, this.img, this.url, this.place}) : super._();

  factory _$AdModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdModelImplFromJson(json);

  @override
  final int id;
  @override
  final String? img;
  @override
  final String? url;
  @override
  final PlaceModel? place;

  @override
  String toString() {
    return 'AdModel(id: $id, img: $img, url: $url, place: $place)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.img, img) || other.img == img) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.place, place) || other.place == place));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, img, url, place);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AdModelImplCopyWith<_$AdModelImpl> get copyWith =>
      __$$AdModelImplCopyWithImpl<_$AdModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdModelImplToJson(
      this,
    );
  }
}

abstract class _AdModel extends AdModel {
  factory _AdModel(
      {required final int id,
      final String? img,
      final String? url,
      final PlaceModel? place}) = _$AdModelImpl;
  _AdModel._() : super._();

  factory _AdModel.fromJson(Map<String, dynamic> json) = _$AdModelImpl.fromJson;

  @override
  int get id;
  @override
  String? get img;
  @override
  String? get url;
  @override
  PlaceModel? get place;
  @override
  @JsonKey(ignore: true)
  _$$AdModelImplCopyWith<_$AdModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
