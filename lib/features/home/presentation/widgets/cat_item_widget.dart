import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/widgets/sections/pressable_scale.dart';
import 'package:flutter_tdd/features/home/data/models/cat_model/cat_model.dart';
import 'package:flutter_tdd/res.dart';

import '../../../../core/theme/text/app_text_style.dart';
import '../../../../core/widgets/CachedImage.dart';

/// A category tile: the image the admin uploaded, on the tint they chose.
///
/// This used to prefer a local SVG matched against the category *name* (a
/// table of 27 keyword rules), which meant a new category showed a generic or
/// plainly wrong icon until the next release, and the admin had no say in how
/// it looked. Now the server's image and colour are the source of truth.
class CatItemWidget extends StatelessWidget {
  final CatModel cat;
  final VoidCallback onTap;

  /// True when [CatModel.img] is a bundled asset path rather than a URL (used
  /// by the few screens that build categories locally).
  final bool isLocalImg;

  const CatItemWidget({super.key, required this.cat, required this.onTap, this.isLocalImg = false});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return PressableScale(
      onTap: onTap,
      semanticLabel: cat.name,
      child: Column(
        children: [
          const SizedBox(height: 4),
          Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: cat.tint ?? colors.surface,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: colors.borderColor),
            ),
            child: isLocalImg
                ? SvgPicture.asset(cat.img ?? Res.logo, width: 36, height: 36)
                : CachedImage(
                    width: 38,
                    height: 38,
                    zoomImage: false,
                    haveRadius: false,
                    fit: BoxFit.contain,
                    bgColor: Colors.transparent,
                    url: cat.img ?? '',
                    // Only while the image loads or if it genuinely fails.
                    placeHolder: AppIcon(AppIcons.shapes, color: colors.primary, size: 24),
                  ),
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Text(
              cat.name ?? "",
              maxLines: 2,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.s12_w500(color: colors.ink).copyWith(height: 1.25),
            ),
          ),
        ],
      ),
    );
  }
}
