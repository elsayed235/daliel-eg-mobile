// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'working_hour_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WorkingHourModel _$WorkingHourModelFromJson(Map<String, dynamic> json) {
  return _WorkingHourModel.fromJson(json);
}

/// @nodoc
mixin _$WorkingHourModel {
  /// 0 = Sunday … 6 = Saturday, matching Dart's DateTime.weekday % 7.
  int get day => throw _privateConstructorUsedError;

  /// "HH:mm"; null when closed.
  String? get from => throw _privateConstructorUsedError;
  String? get to => throw _privateConstructorUsedError;
  bool get isClosed => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $WorkingHourModelCopyWith<WorkingHourModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkingHourModelCopyWith<$Res> {
  factory $WorkingHourModelCopyWith(
          WorkingHourModel value, $Res Function(WorkingHourModel) then) =
      _$WorkingHourModelCopyWithImpl<$Res, WorkingHourModel>;
  @useResult
  $Res call({int day, String? from, String? to, bool isClosed});
}

/// @nodoc
class _$WorkingHourModelCopyWithImpl<$Res, $Val extends WorkingHourModel>
    implements $WorkingHourModelCopyWith<$Res> {
  _$WorkingHourModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? day = null,
    Object? from = freezed,
    Object? to = freezed,
    Object? isClosed = null,
  }) {
    return _then(_value.copyWith(
      day: null == day
          ? _value.day
          : day // ignore: cast_nullable_to_non_nullable
              as int,
      from: freezed == from
          ? _value.from
          : from // ignore: cast_nullable_to_non_nullable
              as String?,
      to: freezed == to
          ? _value.to
          : to // ignore: cast_nullable_to_non_nullable
              as String?,
      isClosed: null == isClosed
          ? _value.isClosed
          : isClosed // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WorkingHourModelImplCopyWith<$Res>
    implements $WorkingHourModelCopyWith<$Res> {
  factory _$$WorkingHourModelImplCopyWith(_$WorkingHourModelImpl value,
          $Res Function(_$WorkingHourModelImpl) then) =
      __$$WorkingHourModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int day, String? from, String? to, bool isClosed});
}

/// @nodoc
class __$$WorkingHourModelImplCopyWithImpl<$Res>
    extends _$WorkingHourModelCopyWithImpl<$Res, _$WorkingHourModelImpl>
    implements _$$WorkingHourModelImplCopyWith<$Res> {
  __$$WorkingHourModelImplCopyWithImpl(_$WorkingHourModelImpl _value,
      $Res Function(_$WorkingHourModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? day = null,
    Object? from = freezed,
    Object? to = freezed,
    Object? isClosed = null,
  }) {
    return _then(_$WorkingHourModelImpl(
      day: null == day
          ? _value.day
          : day // ignore: cast_nullable_to_non_nullable
              as int,
      from: freezed == from
          ? _value.from
          : from // ignore: cast_nullable_to_non_nullable
              as String?,
      to: freezed == to
          ? _value.to
          : to // ignore: cast_nullable_to_non_nullable
              as String?,
      isClosed: null == isClosed
          ? _value.isClosed
          : isClosed // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$WorkingHourModelImpl extends _WorkingHourModel {
  const _$WorkingHourModelImpl(
      {this.day = 0, this.from, this.to, this.isClosed = false})
      : super._();

  factory _$WorkingHourModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkingHourModelImplFromJson(json);

  /// 0 = Sunday … 6 = Saturday, matching Dart's DateTime.weekday % 7.
  @override
  @JsonKey()
  final int day;

  /// "HH:mm"; null when closed.
  @override
  final String? from;
  @override
  final String? to;
  @override
  @JsonKey()
  final bool isClosed;

  @override
  String toString() {
    return 'WorkingHourModel(day: $day, from: $from, to: $to, isClosed: $isClosed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkingHourModelImpl &&
            (identical(other.day, day) || other.day == day) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.isClosed, isClosed) ||
                other.isClosed == isClosed));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, day, from, to, isClosed);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkingHourModelImplCopyWith<_$WorkingHourModelImpl> get copyWith =>
      __$$WorkingHourModelImplCopyWithImpl<_$WorkingHourModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkingHourModelImplToJson(
      this,
    );
  }
}

abstract class _WorkingHourModel extends WorkingHourModel {
  const factory _WorkingHourModel(
      {final int day,
      final String? from,
      final String? to,
      final bool isClosed}) = _$WorkingHourModelImpl;
  const _WorkingHourModel._() : super._();

  factory _WorkingHourModel.fromJson(Map<String, dynamic> json) =
      _$WorkingHourModelImpl.fromJson;

  @override

  /// 0 = Sunday … 6 = Saturday, matching Dart's DateTime.weekday % 7.
  int get day;
  @override

  /// "HH:mm"; null when closed.
  String? get from;
  @override
  String? get to;
  @override
  bool get isClosed;
  @override
  @JsonKey(ignore: true)
  _$$WorkingHourModelImplCopyWith<_$WorkingHourModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
