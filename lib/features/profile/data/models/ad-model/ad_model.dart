import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ad_model.freezed.dart';
part 'ad_model.g.dart';

/// Where a banner is meant to appear. Mirrors `AdvertismentType` on the
/// server, which the dashboard shows as "رئيسية" / "أقسام".
class AdPlacements {
  AdPlacements._();

  /// The big poster carousel on home.
  static const int main = 0;

  /// The slim strip under the search bar.
  static const int department = 1;

  /// The row under the main content.
  static const int secondary = 2;
}

/// What tapping a banner does. Decided by what the dashboard filled in: a
/// place wins over a link, because opening the place inside the app is better
/// than sending the user to a website.
enum AdAction { place, link, none }

@freezed
class AdModel with _$AdModel {
  const AdModel._();

  @JsonSerializable(explicitToJson: true)
  factory AdModel({
    required int id,
    String? img,

    /// Artwork for the dark theme; empty means use [img].
    String? imgDark,
    String? url,

    /// Localized banner title; shown in the link preview before leaving the app.
    String? title,

    /// Optional copy under the artwork in the link preview. The dashboard
    /// leaves it empty for banners that speak for themselves.
    String? description,

    /// `AdPlacements.main` / `AdPlacements.department`.
    @Default(AdPlacements.main) int type,

    /// Set only when the linked place is still active on the server.
    int? placeId,
    String? startDate,
    String? endDate,
    PlaceModel? place,
  }) = _AdModel;

  factory AdModel.fromJson(Map<String, dynamic> json) => _$AdModelFromJson(json);

  int? get targetPlaceId => placeId ?? place?.id;

  /// The artwork to draw for [isDark]: the dark variant when the dashboard
  /// uploaded one, otherwise the normal image.
  String imageFor({required bool isDark}) {
    final dark = (imgDark ?? '').trim();
    if (isDark && dark.isNotEmpty) return dark;
    return (img ?? '').trim();
  }

  bool get hasLink => (url ?? '').trim().isNotEmpty;

  AdAction get action {
    if (targetPlaceId != null) return AdAction.place;
    if (hasLink) return AdAction.link;
    return AdAction.none;
  }
}
