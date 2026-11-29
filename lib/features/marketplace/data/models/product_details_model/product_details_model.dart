import 'package:flutter_tdd/features/marketplace/data/models/product_media_model/product_media_model.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_model/product_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_details_model.freezed.dart';
part 'product_details_model.g.dart';

/// `ProductWithDetailsDto`: the shape **every** product endpoint returns, both
/// the lists and `GetProductDetails`. Keeping the wrapper instead of flattening
/// it means one model for the whole feature.
@unfreezed
@immutable
class ProductDetailsModel with _$ProductDetailsModel {
  ProductDetailsModel._();

  @JsonSerializable(explicitToJson: true)
  factory ProductDetailsModel({
    required ProductModel product,
    @Default([]) List<ProductMediaModel> productMedias,
  }) = _ProductDetailsModel;

  factory ProductDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailsModelFromJson(json);

  /// Photos only; a video has no still to show in a card or a swiper.
  List<String> get imageUrls => productMedias
      .where((e) => e.isImage && (e.path ?? '').isNotEmpty)
      .map((e) => e.path!)
      .toList();

  /// `MainImage` first, then the gallery, so the card and the swiper agree on
  /// which photo comes first.
  List<String> get gallery {
    final main = (product.mainImage ?? '').trim();
    final rest = imageUrls.where((e) => e != main);
    return [if (main.isNotEmpty) main, ...rest];
  }

  String get cover {
    final all = gallery;
    return all.isEmpty ? '' : all.first;
  }
}
