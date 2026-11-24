import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';

class CachedImage extends StatelessWidget {
  final String url;
  final BoxFit? fit;
  final double? height, width, borderWidth;
  final BorderRadius? borderRadius;
  final ColorFilter? colorFilter;
  final Alignment? alignment;
  final Widget? child;
  final Widget? placeHolder;
  final Color? borderColor;
  final Color? bgColor;
  final BoxShape? boxShape;
  final bool? zoomImage;

  final bool haveRadius;

  const CachedImage(
      {super.key,
      required this.url,
      this.fit,
      this.width,
      this.height,
      this.placeHolder,
      this.borderRadius,
      this.colorFilter,
      this.alignment,
      this.child,
      this.boxShape,
      this.borderColor,
      this.borderWidth,
      this.bgColor,
      this.haveRadius = true,
      this.zoomImage});

  /// Use the URL exactly as the server sends it. It used to force https,
  /// but the staging server only serves http, so every image failed and the
  /// placeholder showed everywhere (the API itself is also plain http).
  static String normalize(String url) => url.trim();

  BoxDecoration _decoration(BuildContext context, {DecorationImage? image, Color? color}) {
    return BoxDecoration(
      image: image,
      color: color,
      borderRadius: haveRadius && boxShape != BoxShape.circle ? borderRadius ?? BorderRadius.zero : null,
      shape: boxShape ?? BoxShape.rectangle,
      border: (borderColor != null && borderColor != Colors.transparent)
          ? Border.all(color: borderColor!, width: borderWidth ?? 1)
          : null,
    );
  }

  Widget _fallback(BuildContext context) {
    return Container(
      width: width,
      height: height,
      alignment: Alignment.center,
      clipBehavior: Clip.antiAlias,
      decoration: _decoration(context, color: bgColor ?? context.colors.shimmerBase),
      child: Stack(
        alignment: Alignment.center,
        children: [
          placeHolder ??
              AppIcon(AppIcons.store, color: context.colors.grey, size: _iconSize()),
          if (child != null) Positioned.fill(child: child!),
        ],
      ),
    );
  }

  double _iconSize() {
    final shortest = [width, height].whereType<double>().where((e) => e.isFinite);
    if (shortest.isEmpty) return 28;
    final s = shortest.reduce((a, b) => a < b ? a : b);
    return (s * 0.35).clamp(14, 40).toDouble();
  }

  @override
  Widget build(BuildContext context) {
    final resolved = normalize(url);
    if (resolved.isEmpty || !resolved.startsWith('http')) {
      return _fallback(context);
    }

    // Decode at the size we actually draw instead of full camera resolution:
    // big memory + scroll-jank win on long place lists.
    final dpr = MediaQuery.maybeDevicePixelRatioOf(context) ?? 2.0;
    // Box fit "cover" may scale by height, so decode from the larger side with
    // headroom for typical 4:3 photos to stay sharp.
    final double? w = (width != null && width!.isFinite) ? width : null;
    final double? h = (height != null && height!.isFinite) ? height : null;
    final int? cacheW = w == null ? null : ((h != null && h > w ? h : w) * dpr * 1.34).round();
    final int? cacheH = (cacheW == null && height != null && height!.isFinite) ? (height! * dpr).round() : null;

    return CachedNetworkImage(
      imageUrl: resolved,
      width: width,
      height: height,
      memCacheWidth: cacheW,
      memCacheHeight: cacheH,
      fadeInDuration: const Duration(milliseconds: 220),
      fadeOutDuration: const Duration(milliseconds: 120),
      imageBuilder: (context, imageProvider) => Container(
        width: width,
        height: height,
        decoration: _decoration(
          context,
          image: DecorationImage(image: imageProvider, fit: fit ?? BoxFit.cover, colorFilter: colorFilter),
        ),
        alignment: alignment ?? Alignment.center,
        child: child,
      ),
      // Calm, static placeholder (the old one ran a spinner per image on a
      // 50% teal box, which looked busy and cost frames on long lists).
      placeholder: (context, url) => Container(
        width: width,
        height: height,
        decoration: _decoration(context, color: bgColor ?? context.colors.shimmerBase),
        child: child,
      ),
      errorWidget: (context, url, error) => _fallback(context),
    );
  }
}
