import 'package:freezed_annotation/freezed_annotation.dart';

part 'comment_model.freezed.dart';
part 'comment_model.g.dart';

@freezed
@immutable
class CommentModel with _$CommentModel{
  const CommentModel._();
  @JsonSerializable(explicitToJson: true)
  const factory CommentModel({
    required int id,
    required String date,
     String? userName,
    int? placeId ,
    String ? placeName,
     String? comment,
    String? img,
     int? rate,

    /// The place owner's answer to this review, when they replied.
    String? ownerReply,
    String? ownerReplyAt,
  }) = _CommentModel;


  factory CommentModel.fromJson(Map<String, dynamic> json) =>
      _$CommentModelFromJson(json);
}