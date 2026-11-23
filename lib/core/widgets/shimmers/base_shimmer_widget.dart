import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:shimmer/shimmer.dart';

/// Shimmer wrapper.
///
/// Previously the base colour was the page background (white on white), so
/// skeleton blocks were effectively invisible and loading looked like an
/// empty broken screen. Base/highlight now come from dedicated tokens.
class BaseShimmerWidget extends StatelessWidget {
  final Widget child;

  const BaseShimmerWidget({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: context.colors.shimmerBase,
      highlightColor: context.colors.shimmerHighlight,
      period: const Duration(milliseconds: 1300),
      child: child,
    );
  }
}

/// A solid skeleton block. Wrap a whole skeleton layout in ONE
/// [BaseShimmerWidget] (cheaper and the sweep is in sync) and build it from
/// these blocks.
class SkeletonBox extends StatelessWidget {
  final double? width;
  final double? height;
  final double radius;
  final BoxShape shape;

  const SkeletonBox({super.key, this.width, this.height, this.radius = 8, this.shape = BoxShape.rectangle});

  const SkeletonBox.circle({super.key, required double size})
      : width = size,
        height = size,
        radius = 0,
        shape = BoxShape.circle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: shape,
        borderRadius: shape == BoxShape.circle ? null : BorderRadius.circular(radius),
      ),
    );
  }
}
