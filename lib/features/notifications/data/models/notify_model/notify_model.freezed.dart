// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notify_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

NotifyModel _$NotifyModelFromJson(Map<String, dynamic> json) {
  return _NotifyModel.fromJson(json);
}

/// @nodoc
mixin _$NotifyModel {
  int get id => throw _privateConstructorUsedError;
  String get fkUser => throw _privateConstructorUsedError;
  String get text => throw _privateConstructorUsedError;
  String get date => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NotifyModelCopyWith<NotifyModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotifyModelCopyWith<$Res> {
  factory $NotifyModelCopyWith(
          NotifyModel value, $Res Function(NotifyModel) then) =
      _$NotifyModelCopyWithImpl<$Res, NotifyModel>;
  @useResult
  $Res call({int id, String fkUser, String text, String date});
}

/// @nodoc
class _$NotifyModelCopyWithImpl<$Res, $Val extends NotifyModel>
    implements $NotifyModelCopyWith<$Res> {
  _$NotifyModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fkUser = null,
    Object? text = null,
    Object? date = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      fkUser: null == fkUser
          ? _value.fkUser
          : fkUser // ignore: cast_nullable_to_non_nullable
              as String,
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NotifyModelImplCopyWith<$Res>
    implements $NotifyModelCopyWith<$Res> {
  factory _$$NotifyModelImplCopyWith(
          _$NotifyModelImpl value, $Res Function(_$NotifyModelImpl) then) =
      __$$NotifyModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String fkUser, String text, String date});
}

/// @nodoc
class __$$NotifyModelImplCopyWithImpl<$Res>
    extends _$NotifyModelCopyWithImpl<$Res, _$NotifyModelImpl>
    implements _$$NotifyModelImplCopyWith<$Res> {
  __$$NotifyModelImplCopyWithImpl(
      _$NotifyModelImpl _value, $Res Function(_$NotifyModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fkUser = null,
    Object? text = null,
    Object? date = null,
  }) {
    return _then(_$NotifyModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      fkUser: null == fkUser
          ? _value.fkUser
          : fkUser // ignore: cast_nullable_to_non_nullable
              as String,
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$NotifyModelImpl extends _NotifyModel {
  const _$NotifyModelImpl(
      {required this.id,
      required this.fkUser,
      required this.text,
      required this.date})
      : super._();

  factory _$NotifyModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$NotifyModelImplFromJson(json);

  @override
  final int id;
  @override
  final String fkUser;
  @override
  final String text;
  @override
  final String date;

  @override
  String toString() {
    return 'NotifyModel(id: $id, fkUser: $fkUser, text: $text, date: $date)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotifyModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fkUser, fkUser) || other.fkUser == fkUser) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.date, date) || other.date == date));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, fkUser, text, date);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NotifyModelImplCopyWith<_$NotifyModelImpl> get copyWith =>
      __$$NotifyModelImplCopyWithImpl<_$NotifyModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NotifyModelImplToJson(
      this,
    );
  }
}

abstract class _NotifyModel extends NotifyModel {
  const factory _NotifyModel(
      {required final int id,
      required final String fkUser,
      required final String text,
      required final String date}) = _$NotifyModelImpl;
  const _NotifyModel._() : super._();

  factory _NotifyModel.fromJson(Map<String, dynamic> json) =
      _$NotifyModelImpl.fromJson;

  @override
  int get id;
  @override
  String get fkUser;
  @override
  String get text;
  @override
  String get date;
  @override
  @JsonKey(ignore: true)
  _$$NotifyModelImplCopyWith<_$NotifyModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
