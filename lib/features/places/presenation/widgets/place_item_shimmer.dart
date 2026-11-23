import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/shimmers/base_shimmer_widget.dart';

/// Skeleton that mirrors [PlaceItemWidget] 1:1 (same card, image height and
/// text rows) so nothing jumps when real data replaces it.
class PlaceItemShimmer extends StatelessWidget {
  final bool? allWidth;

  final bool? canFavourite;

  final double imageHeight;

  const PlaceItemShimmer({super.key, this.allWidth, this.canFavourite, this.imageHeight = 150});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      width: allWidth == null ? MediaQuery.sizeOf(context).width * 0.64 : null,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: colors.borderColor),
      ),
      clipBehavior: Clip.antiAlias,
      child: BaseShimmerWidget(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SkeletonBox(height: imageHeight, width: double.infinity, radius: 0),
            const Padding(
              padding: EdgeInsets.fromLTRB(12, 12, 12, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SkeletonBox(height: 14, width: 140),
                  SizedBox(height: 8),
                  SkeletonBox(height: 10, width: 80),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(child: SkeletonBox(height: 10)),
                      SizedBox(width: 24),
                      SkeletonBox(height: 10, width: 32),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
