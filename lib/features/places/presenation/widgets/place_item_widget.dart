import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
import 'package:flutter_tdd/features/home/presentation/pages/home/tabs/main_screen/widgets/main_screen_w_imports.dart';

/// Place card used across home, category lists, favourites, search and
/// "my places".
///
/// Layout: image (rating / favourite / featured badges) → name → category ·
/// distance → address · views. Taps open the place; [onTap] toggles favourite
/// (name kept for backwards compatibility with existing call sites).
class PlaceItemWidget extends StatelessWidget {
  final PlaceModel? model;
  final VoidCallback? onTap;
  final bool isMyPlace;
  final EdgeInsets? margin;
  final EdgeInsets? cardMargin;

  final VoidCallback? refresh;

  final VoidCallback? deletePlace;

  final VoidCallback onRecallData;

  /// Image height; horizontal home carousels use a slightly shorter image.
  final double imageHeight;

  const PlaceItemWidget({
    super.key,
    this.model,
    this.onTap,
    this.margin,
    this.refresh,
    this.cardMargin,
    this.deletePlace,
    this.imageHeight = 150,
    required this.isMyPlace,
    required this.onRecallData,
  });

  @override
  Widget build(BuildContext context) {
    final place = model;
    if (place == null) return const SizedBox.shrink();
    final colors = context.colors;
    final radius = BorderRadius.circular(AppRadius.xl);

    return Padding(
      padding: isMyPlace ? EdgeInsets.zero : (margin ?? EdgeInsets.zero),
      child: Container(
        margin: cardMargin,
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: radius,
          boxShadow: [
            BoxShadow(color: colors.shadowColor, blurRadius: 12, offset: const Offset(0, 4)),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: radius,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () async {
              if (place.id == null) return;
              await AutoRouter.of(context).push<bool>(
                PlaceDetailsRoute(id: place.id!, isMyPlace: isMyPlace),
              );
              // Silent refresh (no skeleton) so favourite / rating changes made
              // inside the details screen are reflected here.
              onRecallData.call();
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Image sits inside the card with a small inset (reference
                // style). A place with no photo shows no image area at all —
                // just its badges — rather than a stand-in that reads as a
                // picture of the place.
                Padding(
                  padding: place.hasImage
                      ? const EdgeInsets.fromLTRB(8, 8, 8, 0)
                      : const EdgeInsets.fromLTRB(14, 12, 14, 0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    child: PlaceItemImgWidget(
                      model: place,
                      onTap: onTap,
                      isMyPlace: isMyPlace,
                      height: imageHeight,
                      refresh: refresh ?? () {},
                      deletePlace: deletePlace ?? () {},
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PlaceDescWidget(
                        placeName: place.name,
                        placeRate: place.totalRatings.toString(),
                        countViews: place.countView.toString(),
                        rate: place.rate?.toDouble() ?? 0.0,
                        category: place.subCatName ?? place.catName,
                      ),
                      const SizedBox(height: 6),
                      PlaceLocationNameWidget(model: place),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
