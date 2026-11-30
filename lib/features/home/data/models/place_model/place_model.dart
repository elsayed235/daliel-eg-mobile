import 'package:flutter_tdd/features/home/data/models/comment_model/comment_model.dart';
import 'package:flutter_tdd/features/home/data/models/working_hour_model/working_hour_model.dart';
import 'package:flutter_tdd/features/home/data/models/img_model/img_model.dart';
import 'package:flutter_tdd/features/home/data/models/offer_model/offer_model.dart';
import 'package:flutter_tdd/features/home/data/models/place_rating_model/place_rating_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'place_model.freezed.dart';

part 'place_model.g.dart';

@unfreezed
@immutable
class PlaceModel with _$PlaceModel {
  PlaceModel._();

  @JsonSerializable(explicitToJson: true)
  factory PlaceModel(
      {int? id,
      int? subCatId,
      String? subCatName,
      int? catId,
      String? catName,
      String? shapChat,
      String? youtupe,
      int? governorateId,
      String? governorateName,
      @JsonKey(defaultValue: "") required String name,
      String? phone,
      String? img,
      String? lat,
      String? lng,
      String? location,
      String? address,
      String? time,

      /// Structured opening hours from the dashboard. Empty when the place
      /// has not filled them in, in which case [isOpenNow] is null.
      @Default(<WorkingHourModel>[]) List<WorkingHourModel> workingHours,

      /// null means "we do not know", not "closed".
      bool? isOpenNow,
      bool? isRate,
      String? whatsUp,
      String? email,
      String? facebook,
      int? rate,
      String? twitter,
      String? instagram,
      String? description,

      /// Who owns the place. The API has always sent it; the model never
      /// parsed it, so the app could not tell an owner from a visitor.
      String? userId,
      List<String>? phoneNumbers,
      required bool isFav,
      required int countView,
      required int totalRatings,
      PlaceRatingModel? starCounts,
      required num distance,
      required bool isSpecial,
      required int price,
      List<ImgModel>? listImg,
      List<CommentModel>? listComment,
      @Default(false) bool hasOrder,
      List<OfferModel>? listOffer}) = _PlaceModel;

  factory PlaceModel.fromJson(Map<String, dynamic> json) => _$PlaceModelFromJson(json);

  /// Whether this place has a real photo.
  ///
  /// Places imported from open map data arrive without one, and a made-up
  /// placeholder would read as a photo of the place. The cards and the
  /// details screen drop the image area entirely instead, and the dashboard
  /// can add a real photo later.
  bool get hasImage {
    final url = (img ?? '').trim();
    if (url.isEmpty) return false;
    final lower = url.toLowerCase();
    // The API sends these when a place has nothing uploaded.
    return !(lower.endsWith('/null') || lower.endsWith('/0') || lower == 'null');
  }

  double ratingSummaryPresent(int normalValue) {
    if (normalValue != 0) {
      var value = normalValue / 100;
      return value;
    } else {
      return 0.0;
    }
  }
}
