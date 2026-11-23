import 'package:freezed_annotation/freezed_annotation.dart';

part 'notify_model.freezed.dart';

part 'notify_model.g.dart';

@freezed
@immutable
class NotifyModel with _$NotifyModel {
  const NotifyModel._();

  @JsonSerializable(explicitToJson: true)
  const factory NotifyModel({
    required int id,
    required String fkUser,
    required String text,
    required String date,
  }) = _NotifyModel;

  factory NotifyModel.fromJson(Map<String, dynamic> json) => _$NotifyModelFromJson(json);

}
