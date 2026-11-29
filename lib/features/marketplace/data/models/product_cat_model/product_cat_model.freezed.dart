// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_cat_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProductCatModel _$ProductCatModelFromJson(Map<String, dynamic> json) {
  return _ProductCatModel.fromJson(json);
}

/// @nodoc
mixin _$ProductCatModel {
  String get id => throw _privateConstructorUsedError;
  String? get nameAr => throw _privateConstructorUsedError;
  String? get nameEn => throw _privateConstructorUsedError;
  String? get img => throw _privateConstructorUsedError;

  /// Parent department, null for a top-level one.
  String? get departmentId => throw _privateConstructorUsedError;
  bool get hasProduct => throw _privateConstructorUsedError;

  /// The server's "all" pseudo-department.
  bool get isAll => throw _privateConstructorUsedError;
  List<ProductCatModel> get subDepartments =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProductCatModelCopyWith<ProductCatModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductCatModelCopyWith<$Res> {
  factory $ProductCatModelCopyWith(
          ProductCatModel value, $Res Function(ProductCatModel) then) =
      _$ProductCatModelCopyWithImpl<$Res, ProductCatModel>;
  @useResult
  $Res call(
      {String id,
      String? nameAr,
      String? nameEn,
      String? img,
      String? departmentId,
      bool hasProduct,
      bool isAll,
      List<ProductCatModel> subDepartments});
}

/// @nodoc
class _$ProductCatModelCopyWithImpl<$Res, $Val extends ProductCatModel>
    implements $ProductCatModelCopyWith<$Res> {
  _$ProductCatModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? nameAr = freezed,
    Object? nameEn = freezed,
    Object? img = freezed,
    Object? departmentId = freezed,
    Object? hasProduct = null,
    Object? isAll = null,
    Object? subDepartments = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      nameAr: freezed == nameAr
          ? _value.nameAr
          : nameAr // ignore: cast_nullable_to_non_nullable
              as String?,
      nameEn: freezed == nameEn
          ? _value.nameEn
          : nameEn // ignore: cast_nullable_to_non_nullable
              as String?,
      img: freezed == img
          ? _value.img
          : img // ignore: cast_nullable_to_non_nullable
              as String?,
      departmentId: freezed == departmentId
          ? _value.departmentId
          : departmentId // ignore: cast_nullable_to_non_nullable
              as String?,
      hasProduct: null == hasProduct
          ? _value.hasProduct
          : hasProduct // ignore: cast_nullable_to_non_nullable
              as bool,
      isAll: null == isAll
          ? _value.isAll
          : isAll // ignore: cast_nullable_to_non_nullable
              as bool,
      subDepartments: null == subDepartments
          ? _value.subDepartments
          : subDepartments // ignore: cast_nullable_to_non_nullable
              as List<ProductCatModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProductCatModelImplCopyWith<$Res>
    implements $ProductCatModelCopyWith<$Res> {
  factory _$$ProductCatModelImplCopyWith(_$ProductCatModelImpl value,
          $Res Function(_$ProductCatModelImpl) then) =
      __$$ProductCatModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String? nameAr,
      String? nameEn,
      String? img,
      String? departmentId,
      bool hasProduct,
      bool isAll,
      List<ProductCatModel> subDepartments});
}

/// @nodoc
class __$$ProductCatModelImplCopyWithImpl<$Res>
    extends _$ProductCatModelCopyWithImpl<$Res, _$ProductCatModelImpl>
    implements _$$ProductCatModelImplCopyWith<$Res> {
  __$$ProductCatModelImplCopyWithImpl(
      _$ProductCatModelImpl _value, $Res Function(_$ProductCatModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? nameAr = freezed,
    Object? nameEn = freezed,
    Object? img = freezed,
    Object? departmentId = freezed,
    Object? hasProduct = null,
    Object? isAll = null,
    Object? subDepartments = null,
  }) {
    return _then(_$ProductCatModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      nameAr: freezed == nameAr
          ? _value.nameAr
          : nameAr // ignore: cast_nullable_to_non_nullable
              as String?,
      nameEn: freezed == nameEn
          ? _value.nameEn
          : nameEn // ignore: cast_nullable_to_non_nullable
              as String?,
      img: freezed == img
          ? _value.img
          : img // ignore: cast_nullable_to_non_nullable
              as String?,
      departmentId: freezed == departmentId
          ? _value.departmentId
          : departmentId // ignore: cast_nullable_to_non_nullable
              as String?,
      hasProduct: null == hasProduct
          ? _value.hasProduct
          : hasProduct // ignore: cast_nullable_to_non_nullable
              as bool,
      isAll: null == isAll
          ? _value.isAll
          : isAll // ignore: cast_nullable_to_non_nullable
              as bool,
      subDepartments: null == subDepartments
          ? _value._subDepartments
          : subDepartments // ignore: cast_nullable_to_non_nullable
              as List<ProductCatModel>,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ProductCatModelImpl extends _ProductCatModel {
  const _$ProductCatModelImpl(
      {required this.id,
      this.nameAr,
      this.nameEn,
      this.img,
      this.departmentId,
      this.hasProduct = false,
      this.isAll = false,
      final List<ProductCatModel> subDepartments = const []})
      : _subDepartments = subDepartments,
        super._();

  factory _$ProductCatModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductCatModelImplFromJson(json);

  @override
  final String id;
  @override
  final String? nameAr;
  @override
  final String? nameEn;
  @override
  final String? img;

  /// Parent department, null for a top-level one.
  @override
  final String? departmentId;
  @override
  @JsonKey()
  final bool hasProduct;

  /// The server's "all" pseudo-department.
  @override
  @JsonKey()
  final bool isAll;
  final List<ProductCatModel> _subDepartments;
  @override
  @JsonKey()
  List<ProductCatModel> get subDepartments {
    if (_subDepartments is EqualUnmodifiableListView) return _subDepartments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subDepartments);
  }

  @override
  String toString() {
    return 'ProductCatModel(id: $id, nameAr: $nameAr, nameEn: $nameEn, img: $img, departmentId: $departmentId, hasProduct: $hasProduct, isAll: $isAll, subDepartments: $subDepartments)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductCatModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.nameAr, nameAr) || other.nameAr == nameAr) &&
            (identical(other.nameEn, nameEn) || other.nameEn == nameEn) &&
            (identical(other.img, img) || other.img == img) &&
            (identical(other.departmentId, departmentId) ||
                other.departmentId == departmentId) &&
            (identical(other.hasProduct, hasProduct) ||
                other.hasProduct == hasProduct) &&
            (identical(other.isAll, isAll) || other.isAll == isAll) &&
            const DeepCollectionEquality()
                .equals(other._subDepartments, _subDepartments));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      nameAr,
      nameEn,
      img,
      departmentId,
      hasProduct,
      isAll,
      const DeepCollectionEquality().hash(_subDepartments));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductCatModelImplCopyWith<_$ProductCatModelImpl> get copyWith =>
      __$$ProductCatModelImplCopyWithImpl<_$ProductCatModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductCatModelImplToJson(
      this,
    );
  }
}

abstract class _ProductCatModel extends ProductCatModel {
  const factory _ProductCatModel(
      {required final String id,
      final String? nameAr,
      final String? nameEn,
      final String? img,
      final String? departmentId,
      final bool hasProduct,
      final bool isAll,
      final List<ProductCatModel> subDepartments}) = _$ProductCatModelImpl;
  const _ProductCatModel._() : super._();

  factory _ProductCatModel.fromJson(Map<String, dynamic> json) =
      _$ProductCatModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get nameAr;
  @override
  String? get nameEn;
  @override
  String? get img;
  @override

  /// Parent department, null for a top-level one.
  String? get departmentId;
  @override
  bool get hasProduct;
  @override

  /// The server's "all" pseudo-department.
  bool get isAll;
  @override
  List<ProductCatModel> get subDepartments;
  @override
  @JsonKey(ignore: true)
  _$$ProductCatModelImplCopyWith<_$ProductCatModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
