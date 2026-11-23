import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ad_model.freezed.dart';
part 'ad_model.g.dart';

@freezed
class AdModel with _$AdModel{
  const AdModel._();
  @JsonSerializable(explicitToJson: true)
  factory AdModel({
    required int id,
    String? img,
    String? url,
    PlaceModel? place,
  }) = _AdModel;


  factory AdModel.fromJson(Map<String, dynamic> json) =>
      _$AdModelFromJson(json);
}