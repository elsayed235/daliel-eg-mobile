// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_media_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProductMediaModel _$ProductMediaModelFromJson(Map<String, dynamic> json) {
  return _ProductMediaModel.fromJson(json);
}

/// @nodoc
mixin _$ProductMediaModel {
  String get id => throw _privateConstructorUsedError;
  String? get productId => throw _privateConstructorUsedError;
  String? get path => throw _privateConstructorUsedError;
  int get type => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductMediaModelCopyWith<ProductMediaModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductMediaModelCopyWith<$Res> {
  factory $ProductMediaModelCopyWith(
          ProductMediaModel value, $Res Function(ProductMediaModel) then) =
      _$ProductMediaModelCopyWithImpl<$Res, ProductMediaModel>;
  @useResult
  $Res call({String id, String? productId, String? path, int type});
}

/// @nodoc
class _$ProductMediaModelCopyWithImpl<$Res, $Val extends ProductMediaModel>
    implements $ProductMediaModelCopyWith<$Res> {
  _$ProductMediaModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? productId = freezed,
    Object? path = freezed,
    Object? type = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      productId: freezed == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String?,
      path: freezed == path
          ? _value.path
          : path // ignore: cast_nullable_to_non_nullable
              as String?,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProductMediaModelImplCopyWith<$Res>
    implements $ProductMediaModelCopyWith<$Res> {
  factory _$$ProductMediaModelImplCopyWith(_$ProductMediaModelImpl value,
          $Res Function(_$ProductMediaModelImpl) then) =
      __$$ProductMediaModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String? productId, String? path, int type});
}

/// @nodoc
class __$$ProductMediaModelImplCopyWithImpl<$Res>
    extends _$ProductMediaModelCopyWithImpl<$Res, _$ProductMediaModelImpl>
    implements _$$ProductMediaModelImplCopyWith<$Res> {
  __$$ProductMediaModelImplCopyWithImpl(_$ProductMediaModelImpl _value,
      $Res Function(_$ProductMediaModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? productId = freezed,
    Object? path = freezed,
    Object? type = null,
  }) {
    return _then(_$ProductMediaModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      productId: freezed == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as String?,
      path: freezed == path
          ? _value.path
          : path // ignore: cast_nullable_to_non_nullable
              as String?,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ProductMediaModelImpl extends _ProductMediaModel {
  const _$ProductMediaModelImpl(
      {required this.id,
      this.productId,
      this.path,
      this.type = ProductMediaTypes.image})
      : super._();

  factory _$ProductMediaModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductMediaModelImplFromJson(json);

  @override
  final String id;
  @override
  final String? productId;
  @override
  final String? path;
  @override
  @JsonKey()
  final int type;

  @override
  String toString() {
    return 'ProductMediaModel(id: $id, productId: $productId, path: $path, type: $type)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductMediaModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.path, path) || other.path == path) &&
            (identical(other.type, type) || other.type == type));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, productId, path, type);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductMediaModelImplCopyWith<_$ProductMediaModelImpl> get copyWith =>
      __$$ProductMediaModelImplCopyWithImpl<_$ProductMediaModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductMediaModelImplToJson(
      this,
    );
  }
}

abstract class _ProductMediaModel extends ProductMediaModel {
  const factory _ProductMediaModel(
      {required final String id,
      final String? productId,
      final String? path,
      final int type}) = _$ProductMediaModelImpl;
  const _ProductMediaModel._() : super._();

  factory _ProductMediaModel.fromJson(Map<String, dynamic> json) =
      _$ProductMediaModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get productId;
  @override
  String? get path;
  @override
  int get type;
  @override
  @JsonKey(ignore: true)
  _$$ProductMediaModelImplCopyWith<_$ProductMediaModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
