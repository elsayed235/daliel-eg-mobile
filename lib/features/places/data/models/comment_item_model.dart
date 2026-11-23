import 'package:freezed_annotation/freezed_annotation.dart';

part 'comment_item_model.freezed.dart';
part 'comment_item_model.g.dart';

@freezed
class CommentItemModel with _$CommentItemModel{
  const CommentItemModel._();
  @JsonSerializable(explicitToJson: true)
  factory CommentItemModel({
    required int id ,
    required String date,
    required String comment,
    required int placeId,
    required String placeName,
  }) = _CommentItemModel;


  factory CommentItemModel.fromJson(Map<String, dynamic> json) =>
      _$CommentItemModelFromJson(json);
}