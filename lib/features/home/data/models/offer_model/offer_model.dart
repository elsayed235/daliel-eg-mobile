import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'offer_model.freezed.dart';

part 'offer_model.g.dart';

@unfreezed
@immutable
class OfferModel with _$OfferModel {
  const OfferModel._();

  @JsonSerializable(explicitToJson: true)
  factory OfferModel(
      {required int id,
      required String img,
      String? title,
      String? period,
      String? placeName,
       String? catName,
       int? placeId,
      PlaceModel? placeInfo}) = _OfferModel;

  factory OfferModel.fromJson(Map<String, dynamic> json) => _$OfferModelFromJson(json);
}
