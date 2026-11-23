// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'img_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ImgModel _$ImgModelFromJson(Map<String, dynamic> json) {
  return _ImgModel.fromJson(json);
}

/// @nodoc
mixin _$ImgModel {
  int get id => throw _privateConstructorUsedError;
  String get img => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ImgModelCopyWith<ImgModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImgModelCopyWith<$Res> {
  factory $ImgModelCopyWith(ImgModel value, $Res Function(ImgModel) then) =
      _$ImgModelCopyWithImpl<$Res, ImgModel>;
  @useResult
  $Res call({int id, String img});
}

/// @nodoc
class _$ImgModelCopyWithImpl<$Res, $Val extends ImgModel>
    implements $ImgModelCopyWith<$Res> {
  _$ImgModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? img = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      img: null == img
          ? _value.img
          : img // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ImgModelImplCopyWith<$Res>
    implements $ImgModelCopyWith<$Res> {
  factory _$$ImgModelImplCopyWith(
          _$ImgModelImpl value, $Res Function(_$ImgModelImpl) then) =
      __$$ImgModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String img});
}

/// @nodoc
class __$$ImgModelImplCopyWithImpl<$Res>
    extends _$ImgModelCopyWithImpl<$Res, _$ImgModelImpl>
    implements _$$ImgModelImplCopyWith<$Res> {
  __$$ImgModelImplCopyWithImpl(
      _$ImgModelImpl _value, $Res Function(_$ImgModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? img = null,
  }) {
    return _then(_$ImgModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      img: null == img
          ? _value.img
          : img // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ImgModelImpl extends _ImgModel {
  const _$ImgModelImpl({required this.id, required this.img}) : super._();

  factory _$ImgModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImgModelImplFromJson(json);

  @override
  final int id;
  @override
  final String img;

  @override
  String toString() {
    return 'ImgModel(id: $id, img: $img)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImgModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.img, img) || other.img == img));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, img);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ImgModelImplCopyWith<_$ImgModelImpl> get copyWith =>
      __$$ImgModelImplCopyWithImpl<_$ImgModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ImgModelImplToJson(
      this,
    );
  }
}

abstract class _ImgModel extends ImgModel {
  const factory _ImgModel({required final int id, required final String img}) =
      _$ImgModelImpl;
  const _ImgModel._() : super._();

  factory _ImgModel.fromJson(Map<String, dynamic> json) =
      _$ImgModelImpl.fromJson;

  @override
  int get id;
  @override
  String get img;
  @override
  @JsonKey(ignore: true)
  _$$ImgModelImplCopyWith<_$ImgModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
