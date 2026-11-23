import 'package:freezed_annotation/freezed_annotation.dart';

part 'place_rating_model.freezed.dart';
part 'place_rating_model.g.dart';

@freezed
class PlaceRatingModel with _$PlaceRatingModel{
  const PlaceRatingModel._();
  @JsonSerializable(explicitToJson: true)
  factory PlaceRatingModel({
    @JsonKey(name: "1") required int one,
    @JsonKey(name: "2") required int two,
    @JsonKey(name: "3") required int three,
    @JsonKey(name: "4") required int four,
    @JsonKey(name: "5") required int five,
  }) = _PlaceRatingModel;


  factory PlaceRatingModel.fromJson(Map<String, dynamic> json) =>
      _$PlaceRatingModelFromJson(json);

  double ratingSummaryPresent(int normalValue){
    if(normalValue != 0){
      var value = normalValue * 5 / 100;
      return value;
    }else {
      return 0.0 ;
    }
  }
}