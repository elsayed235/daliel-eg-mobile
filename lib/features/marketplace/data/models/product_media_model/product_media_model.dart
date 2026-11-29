import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_media_model.freezed.dart';
part 'product_media_model.g.dart';

/// `ProductMediaType` on the server.
class ProductMediaTypes {
  ProductMediaTypes._();

  static const int image = 0;
  static const int video = 1;
}

@freezed
class ProductMediaModel with _$ProductMediaModel {
  const ProductMediaModel._();

  @JsonSerializable(explicitToJson: true)
  const factory ProductMediaModel({
    required String id,
    String? productId,
    String? path,
    @Default(ProductMediaTypes.image) int type,
  }) = _ProductMediaModel;

  factory ProductMediaModel.fromJson(Map<String, dynamic> json) =>
      _$ProductMediaModelFromJson(json);

  bool get isImage => type == ProductMediaTypes.image;
}
