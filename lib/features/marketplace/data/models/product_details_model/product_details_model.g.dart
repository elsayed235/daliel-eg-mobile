// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductDetailsModelImpl _$$ProductDetailsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ProductDetailsModelImpl(
      product: ProductModel.fromJson(json['product'] as Map<String, dynamic>),
      productMedias: (json['productMedias'] as List<dynamic>?)
              ?.map(
                  (e) => ProductMediaModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$ProductDetailsModelImplToJson(
        _$ProductDetailsModelImpl instance) =>
    <String, dynamic>{
      'product': instance.product.toJson(),
      'productMedias': instance.productMedias.map((e) => e.toJson()).toList(),
    };
