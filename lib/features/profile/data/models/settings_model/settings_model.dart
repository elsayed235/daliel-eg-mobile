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

    // ------------------------------------------------- app control
    // Set in the dashboard, read on launch. They let a release be required,
    // or a whole section switched off, without shipping a new build.

    String? minAppVersionAndroid,
    String? minAppVersionIos,
    @Default(false) bool forceUpdate,
    @Default(false) bool maintenanceMode,
    String? maintenanceMessage,

    /// Kill switches. Default true so a server that predates these fields
    /// (or a failed settings call) never hides a working feature.
    @Default(true) bool marketplaceEnabled,
    @Default(true) bool chatEnabled,
    @Default(true) bool walletEnabled,
  }) = _SettingsModel;


  factory SettingsModel.fromJson(Map<String, dynamic> json) =>
      _$SettingsModelFromJson(json);

  /// Whether [current] is older than the minimum this platform accepts.
  ///
  /// Compares the dotted parts numerically, so "1.1.9" counts as older than
  /// "1.1.38" — a plain string compare gets that backwards.
  bool needsUpdate({required String current, required bool isIos}) {
    final minimum = (isIos ? minAppVersionIos : minAppVersionAndroid) ?? '';
    return _compare(current, minimum) < 0;
  }

  static int _compare(String a, String b) {
    if (a.trim().isEmpty || b.trim().isEmpty) return 0;
    List<int> parts(String v) => v
        .split('+')
        .first
        .split('.')
        .map((e) => int.tryParse(e.trim()) ?? 0)
        .toList();
    final left = parts(a);
    final right = parts(b);
    for (var i = 0; i < (left.length > right.length ? left.length : right.length); i++) {
      final l = i < left.length ? left[i] : 0;
      final r = i < right.length ? right[i] : 0;
      if (l != r) return l.compareTo(r);
    }
    return 0;
  }
}
