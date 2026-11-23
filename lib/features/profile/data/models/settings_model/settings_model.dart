import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_model.freezed.dart';
part 'settings_model.g.dart';

@freezed
class SettingsModel with _$SettingsModel{
  const SettingsModel._();
  @JsonSerializable(explicitToJson: true)
  factory SettingsModel({
    required String phone,
    required String aboutUs,
    required String condtions,
  }) = _SettingsModel;


  factory SettingsModel.fromJson(Map<String, dynamic> json) =>
      _$SettingsModelFromJson(json);
}