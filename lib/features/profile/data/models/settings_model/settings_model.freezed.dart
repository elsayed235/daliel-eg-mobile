// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SettingsModel _$SettingsModelFromJson(Map<String, dynamic> json) {
  return _SettingsModel.fromJson(json);
}

/// @nodoc
mixin _$SettingsModel {
  String get phone => throw _privateConstructorUsedError;
  String get aboutUs => throw _privateConstructorUsedError;
  String get condtions =>
      throw _privateConstructorUsedError; // ------------------------------------------------- app control
// Set in the dashboard, read on launch. They let a release be required,
// or a whole section switched off, without shipping a new build.
  String? get minAppVersionAndroid => throw _privateConstructorUsedError;
  String? get minAppVersionIos => throw _privateConstructorUsedError;
  bool get forceUpdate => throw _privateConstructorUsedError;
  bool get maintenanceMode => throw _privateConstructorUsedError;
  String? get maintenanceMessage => throw _privateConstructorUsedError;

  /// Kill switches. Default true so a server that predates these fields
  /// (or a failed settings call) never hides a working feature.
  bool get marketplaceEnabled => throw _privateConstructorUsedError;
  bool get chatEnabled => throw _privateConstructorUsedError;
  bool get walletEnabled => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SettingsModelCopyWith<SettingsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SettingsModelCopyWith<$Res> {
  factory $SettingsModelCopyWith(
          SettingsModel value, $Res Function(SettingsModel) then) =
      _$SettingsModelCopyWithImpl<$Res, SettingsModel>;
  @useResult
  $Res call(
      {String phone,
      String aboutUs,
      String condtions,
      String? minAppVersionAndroid,
      String? minAppVersionIos,
      bool forceUpdate,
      bool maintenanceMode,
      String? maintenanceMessage,
      bool marketplaceEnabled,
      bool chatEnabled,
      bool walletEnabled});
}

/// @nodoc
class _$SettingsModelCopyWithImpl<$Res, $Val extends SettingsModel>
    implements $SettingsModelCopyWith<$Res> {
  _$SettingsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phone = null,
    Object? aboutUs = null,
    Object? condtions = null,
    Object? minAppVersionAndroid = freezed,
    Object? minAppVersionIos = freezed,
    Object? forceUpdate = null,
    Object? maintenanceMode = null,
    Object? maintenanceMessage = freezed,
    Object? marketplaceEnabled = null,
    Object? chatEnabled = null,
    Object? walletEnabled = null,
  }) {
    return _then(_value.copyWith(
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      aboutUs: null == aboutUs
          ? _value.aboutUs
          : aboutUs // ignore: cast_nullable_to_non_nullable
              as String,
      condtions: null == condtions
          ? _value.condtions
          : condtions // ignore: cast_nullable_to_non_nullable
              as String,
      minAppVersionAndroid: freezed == minAppVersionAndroid
          ? _value.minAppVersionAndroid
          : minAppVersionAndroid // ignore: cast_nullable_to_non_nullable
              as String?,
      minAppVersionIos: freezed == minAppVersionIos
          ? _value.minAppVersionIos
          : minAppVersionIos // ignore: cast_nullable_to_non_nullable
              as String?,
      forceUpdate: null == forceUpdate
          ? _value.forceUpdate
          : forceUpdate // ignore: cast_nullable_to_non_nullable
              as bool,
      maintenanceMode: null == maintenanceMode
          ? _value.maintenanceMode
          : maintenanceMode // ignore: cast_nullable_to_non_nullable
              as bool,
      maintenanceMessage: freezed == maintenanceMessage
          ? _value.maintenanceMessage
          : maintenanceMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      marketplaceEnabled: null == marketplaceEnabled
          ? _value.marketplaceEnabled
          : marketplaceEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      chatEnabled: null == chatEnabled
          ? _value.chatEnabled
          : chatEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      walletEnabled: null == walletEnabled
          ? _value.walletEnabled
          : walletEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SettingsModelImplCopyWith<$Res>
    implements $SettingsModelCopyWith<$Res> {
  factory _$$SettingsModelImplCopyWith(
          _$SettingsModelImpl value, $Res Function(_$SettingsModelImpl) then) =
      __$$SettingsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String phone,
      String aboutUs,
      String condtions,
      String? minAppVersionAndroid,
      String? minAppVersionIos,
      bool forceUpdate,
      bool maintenanceMode,
      String? maintenanceMessage,
      bool marketplaceEnabled,
      bool chatEnabled,
      bool walletEnabled});
}

/// @nodoc
class __$$SettingsModelImplCopyWithImpl<$Res>
    extends _$SettingsModelCopyWithImpl<$Res, _$SettingsModelImpl>
    implements _$$SettingsModelImplCopyWith<$Res> {
  __$$SettingsModelImplCopyWithImpl(
      _$SettingsModelImpl _value, $Res Function(_$SettingsModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phone = null,
    Object? aboutUs = null,
    Object? condtions = null,
    Object? minAppVersionAndroid = freezed,
    Object? minAppVersionIos = freezed,
    Object? forceUpdate = null,
    Object? maintenanceMode = null,
    Object? maintenanceMessage = freezed,
    Object? marketplaceEnabled = null,
    Object? chatEnabled = null,
    Object? walletEnabled = null,
  }) {
    return _then(_$SettingsModelImpl(
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      aboutUs: null == aboutUs
          ? _value.aboutUs
          : aboutUs // ignore: cast_nullable_to_non_nullable
              as String,
      condtions: null == condtions
          ? _value.condtions
          : condtions // ignore: cast_nullable_to_non_nullable
              as String,
      minAppVersionAndroid: freezed == minAppVersionAndroid
          ? _value.minAppVersionAndroid
          : minAppVersionAndroid // ignore: cast_nullable_to_non_nullable
              as String?,
      minAppVersionIos: freezed == minAppVersionIos
          ? _value.minAppVersionIos
          : minAppVersionIos // ignore: cast_nullable_to_non_nullable
              as String?,
      forceUpdate: null == forceUpdate
          ? _value.forceUpdate
          : forceUpdate // ignore: cast_nullable_to_non_nullable
              as bool,
      maintenanceMode: null == maintenanceMode
          ? _value.maintenanceMode
          : maintenanceMode // ignore: cast_nullable_to_non_nullable
              as bool,
      maintenanceMessage: freezed == maintenanceMessage
          ? _value.maintenanceMessage
          : maintenanceMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      marketplaceEnabled: null == marketplaceEnabled
          ? _value.marketplaceEnabled
          : marketplaceEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      chatEnabled: null == chatEnabled
          ? _value.chatEnabled
          : chatEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      walletEnabled: null == walletEnabled
          ? _value.walletEnabled
          : walletEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$SettingsModelImpl extends _SettingsModel {
  _$SettingsModelImpl(
      {required this.phone,
      required this.aboutUs,
      required this.condtions,
      this.minAppVersionAndroid,
      this.minAppVersionIos,
      this.forceUpdate = false,
      this.maintenanceMode = false,
      this.maintenanceMessage,
      this.marketplaceEnabled = true,
      this.chatEnabled = true,
      this.walletEnabled = true})
      : super._();

  factory _$SettingsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SettingsModelImplFromJson(json);

  @override
  final String phone;
  @override
  final String aboutUs;
  @override
  final String condtions;
// ------------------------------------------------- app control
// Set in the dashboard, read on launch. They let a release be required,
// or a whole section switched off, without shipping a new build.
  @override
  final String? minAppVersionAndroid;
  @override
  final String? minAppVersionIos;
  @override
  @JsonKey()
  final bool forceUpdate;
  @override
  @JsonKey()
  final bool maintenanceMode;
  @override
  final String? maintenanceMessage;

  /// Kill switches. Default true so a server that predates these fields
  /// (or a failed settings call) never hides a working feature.
  @override
  @JsonKey()
  final bool marketplaceEnabled;
  @override
  @JsonKey()
  final bool chatEnabled;
  @override
  @JsonKey()
  final bool walletEnabled;

  @override
  String toString() {
    return 'SettingsModel(phone: $phone, aboutUs: $aboutUs, condtions: $condtions, minAppVersionAndroid: $minAppVersionAndroid, minAppVersionIos: $minAppVersionIos, forceUpdate: $forceUpdate, maintenanceMode: $maintenanceMode, maintenanceMessage: $maintenanceMessage, marketplaceEnabled: $marketplaceEnabled, chatEnabled: $chatEnabled, walletEnabled: $walletEnabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SettingsModelImpl &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.aboutUs, aboutUs) || other.aboutUs == aboutUs) &&
            (identical(other.condtions, condtions) ||
                other.condtions == condtions) &&
            (identical(other.minAppVersionAndroid, minAppVersionAndroid) ||
                other.minAppVersionAndroid == minAppVersionAndroid) &&
            (identical(other.minAppVersionIos, minAppVersionIos) ||
                other.minAppVersionIos == minAppVersionIos) &&
            (identical(other.forceUpdate, forceUpdate) ||
                other.forceUpdate == forceUpdate) &&
            (identical(other.maintenanceMode, maintenanceMode) ||
                other.maintenanceMode == maintenanceMode) &&
            (identical(other.maintenanceMessage, maintenanceMessage) ||
                other.maintenanceMessage == maintenanceMessage) &&
            (identical(other.marketplaceEnabled, marketplaceEnabled) ||
                other.marketplaceEnabled == marketplaceEnabled) &&
            (identical(other.chatEnabled, chatEnabled) ||
                other.chatEnabled == chatEnabled) &&
            (identical(other.walletEnabled, walletEnabled) ||
                other.walletEnabled == walletEnabled));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      phone,
      aboutUs,
      condtions,
      minAppVersionAndroid,
      minAppVersionIos,
      forceUpdate,
      maintenanceMode,
      maintenanceMessage,
      marketplaceEnabled,
      chatEnabled,
      walletEnabled);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SettingsModelImplCopyWith<_$SettingsModelImpl> get copyWith =>
      __$$SettingsModelImplCopyWithImpl<_$SettingsModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SettingsModelImplToJson(
      this,
    );
  }
}

abstract class _SettingsModel extends SettingsModel {
  factory _SettingsModel(
      {required final String phone,
      required final String aboutUs,
      required final String condtions,
      final String? minAppVersionAndroid,
      final String? minAppVersionIos,
      final bool forceUpdate,
      final bool maintenanceMode,
      final String? maintenanceMessage,
      final bool marketplaceEnabled,
      final bool chatEnabled,
      final bool walletEnabled}) = _$SettingsModelImpl;
  _SettingsModel._() : super._();

  factory _SettingsModel.fromJson(Map<String, dynamic> json) =
      _$SettingsModelImpl.fromJson;

  @override
  String get phone;
  @override
  String get aboutUs;
  @override
  String get condtions;
  @override // ------------------------------------------------- app control
// Set in the dashboard, read on launch. They let a release be required,
// or a whole section switched off, without shipping a new build.
  String? get minAppVersionAndroid;
  @override
  String? get minAppVersionIos;
  @override
  bool get forceUpdate;
  @override
  bool get maintenanceMode;
  @override
  String? get maintenanceMessage;
  @override

  /// Kill switches. Default true so a server that predates these fields
  /// (or a failed settings call) never hides a working feature.
  bool get marketplaceEnabled;
  @override
  bool get chatEnabled;
  @override
  bool get walletEnabled;
  @override
  @JsonKey(ignore: true)
  _$$SettingsModelImplCopyWith<_$SettingsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
