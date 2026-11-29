import 'package:freezed_annotation/freezed_annotation.dart';

part 'working_hour_model.freezed.dart';
part 'working_hour_model.g.dart';

/// One day's opening hours for a place.
@freezed
class WorkingHourModel with _$WorkingHourModel {
  const WorkingHourModel._();

  @JsonSerializable(explicitToJson: true)
  const factory WorkingHourModel({
    /// 0 = Sunday … 6 = Saturday, matching Dart's DateTime.weekday % 7.
    @Default(0) int day,

    /// "HH:mm"; null when closed.
    String? from,
    String? to,
    @Default(false) bool isClosed,
  }) = _WorkingHourModel;

  factory WorkingHourModel.fromJson(Map<String, dynamic> json) =>
      _$WorkingHourModelFromJson(json);
}
