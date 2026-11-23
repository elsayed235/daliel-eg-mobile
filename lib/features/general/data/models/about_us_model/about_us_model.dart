import 'package:freezed_annotation/freezed_annotation.dart';

part 'about_us_model.freezed.dart';
part 'about_us_model.g.dart';

@freezed
class AboutUsModel with _$AboutUsModel{
  const AboutUsModel._();
  @JsonSerializable(explicitToJson: true)
  factory AboutUsModel({
   required String aboutUs,
  }) = _AboutUsModel;


  factory AboutUsModel.fromJson(Map<String, dynamic> json) =>
      _$AboutUsModelFromJson(json);
}