import 'package:freezed_annotation/freezed_annotation.dart';

part 'forget_pass_model.freezed.dart';
part 'forget_pass_model.g.dart';

@freezed
class ForgetPassModel with _$ForgetPassModel{
  const ForgetPassModel._();
  @JsonSerializable(explicitToJson: true)
  factory ForgetPassModel({
    /// Null in production: the server sends the code by SMS and never
    /// returns it, so the app cannot (and must not) check it locally.
    int? code,
    required String userId
  }) = _ForgetPassModel;


  factory ForgetPassModel.fromJson(Map<String, dynamic> json) =>
      _$ForgetPassModelFromJson(json);
}