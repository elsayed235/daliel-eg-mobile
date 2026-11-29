import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_comment_model.freezed.dart';
part 'product_comment_model.g.dart';

/// A comment on a marketplace listing (`ProductCommentDto`).
@freezed
class ProductCommentModel with _$ProductCommentModel {
  const ProductCommentModel._();

  @JsonSerializable(explicitToJson: true)
  const factory ProductCommentModel({
    required String id,
    String? productId,
    String? userId,
    String? userFullName,
    String? comment,
    String? image,
    String? createTime,
    String? updateTime,
  }) = _ProductCommentModel;

  factory ProductCommentModel.fromJson(Map<String, dynamic> json) =>
      _$ProductCommentModelFromJson(json);
}
