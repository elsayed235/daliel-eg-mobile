import 'package:freezed_annotation/freezed_annotation.dart';

part 'img_model.freezed.dart';
part 'img_model.g.dart';

@freezed
@immutable
class ImgModel with _$ImgModel{
  const ImgModel._();
  @JsonSerializable(explicitToJson: true)
  const factory ImgModel({
    required int id,
    required String img,

  }) = _ImgModel;


  factory ImgModel.fromJson(Map<String, dynamic> json) =>
      _$ImgModelFromJson(json);
}