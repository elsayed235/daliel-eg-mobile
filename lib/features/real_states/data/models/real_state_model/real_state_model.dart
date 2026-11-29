import 'package:freezed_annotation/freezed_annotation.dart';

import '../image_model/image_model.dart';

part 'real_state_model.freezed.dart';
part 'real_state_model.g.dart';

@freezed
class RealStateModel with _$RealStateModel{
  const RealStateModel._();
  @JsonSerializable(explicitToJson: true)
  factory RealStateModel({
    required String id,
     String? title,
     String? desc,
    required int type,
    required String date,
    required bool isActive,
    required String userId,
     String? lat,
     String? lng,
    required double distance ,
     String? location,
     String? phoneNumber,
    required bool isFurnishedApartment ,

    /// Asking price. A property ad without one is not usable, so the server
    /// now carries it; null means the seller left it blank.
    num? price,

    /// Area in square metres.
    int? area,
    int? rooms,
    int? bathrooms,
    int? floor,
    required List<ImageModel> images
  }) = _RealStateModel;


  factory RealStateModel.fromJson(Map<String, dynamic> json) =>
      _$RealStateModelFromJson(json);
}
