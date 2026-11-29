
import 'package:freezed_annotation/freezed_annotation.dart';

part 'job_model.freezed.dart';
part 'job_model.g.dart';


@freezed
class JobModel with _$JobModel{
  const JobModel._();
  @JsonSerializable(explicitToJson: true)
  const factory JobModel({
    required String id,
    required String userId,
    required String title,
    @JsonKey(name: "desc",) required  String description,
    required String expireDate,
    required String date,
     String? location,
    required int distance,
    required int salary,
    required bool isActive,

    /// How to reach the employer. There was no way to apply at all before.
    String? phone,
    String? whatsapp,
    String? companyName,
  }) = _JobModel;


  factory JobModel.fromJson(Map<String, dynamic> json) =>
      _$JobModelFromJson(json);




}

