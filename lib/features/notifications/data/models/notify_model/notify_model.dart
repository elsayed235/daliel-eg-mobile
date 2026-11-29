import 'package:freezed_annotation/freezed_annotation.dart';

part 'notify_model.freezed.dart';

part 'notify_model.g.dart';

/// One row of `GetUserNotification`.
///
/// Unfreezed so marking a single notification as read can flip [isRead] in
/// place instead of re-downloading the whole list.
@unfreezed
@immutable
class NotifyModel with _$NotifyModel {
  NotifyModel._();

  @JsonSerializable(explicitToJson: true)
  factory NotifyModel({
    required int id,
    @JsonKey(defaultValue: "") required String fkUser,
    @JsonKey(defaultValue: "") required String text,
    @JsonKey(defaultValue: "") required String date,
    @Default(false) bool isRead,

    /// Delivery channel on the server (`NotificationType`: FCM / Email / SMS),
    /// not a deep-link kind — what to open comes from the ids below.
    @Default(0) int type,

    /// Set when the notification is about a marketplace listing.
    String? productId,

    /// Set when it is about a place.
    int? placeId,
  }) = _NotifyModel;

  factory NotifyModel.fromJson(Map<String, dynamic> json) => _$NotifyModelFromJson(json);

  /// Whether tapping the row leads anywhere.
  bool get hasTarget => placeId != null || (productId ?? '').isNotEmpty;
}
