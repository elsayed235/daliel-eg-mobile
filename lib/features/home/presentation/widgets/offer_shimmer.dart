import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/widgets/shimmers/base_shimmer_widget.dart';

/// Matches [OfferWidget] (same size/radius) to avoid layout shift.
class OfferShimmer extends StatelessWidget {
  final double height;
  final double? width;

  const OfferShimmer({super.key, this.height = 168, this.width});

  @override
  Widget build(BuildContext context) {
    return BaseShimmerWidget(
      child: SkeletonBox(
        width: width ?? double.infinity,
        height: height,
        radius: 18,
      ),
    );
  }
}
