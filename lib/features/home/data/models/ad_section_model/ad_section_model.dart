import 'package:flutter_tdd/features/profile/data/models/ad-model/ad_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ad_section_model.freezed.dart';
part 'ad_section_model.g.dart';

/// One banner slot on the home screen, as the dashboard configured it, plus
/// the banners scheduled in it right now (`ListAdSections`).
///
/// The app draws whatever sections come back, in the order given. A slot the
/// admin switched off is simply not in the list, so hiding a slot, re-ordering
/// the slots or adding a new one never needs an app release.
@freezed
class AdSectionModel with _$AdSectionModel {
  const AdSectionModel._();

  @JsonSerializable(explicitToJson: true)
  const factory AdSectionModel({
    /// `AdPlacements.main` / `department` / `secondary`.
    @Default(AdPlacements.main) int type,

    /// Optional heading above the slot; empty means artwork only.
    @Default("") String title,
    @Default(0) int sortOrder,
    @Default([]) List<AdModel> ads,
  }) = _AdSectionModel;

  factory AdSectionModel.fromJson(Map<String, dynamic> json) =>
      _$AdSectionModelFromJson(json);

  bool get hasAds => ads.isNotEmpty;
}
