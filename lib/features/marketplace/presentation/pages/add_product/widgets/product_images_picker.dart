import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/CachedImage.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_media_model/product_media_model.dart';
import 'package:flutter_tdd/features/marketplace/presentation/pages/add_product/add_product_controller.dart';

/// Photo strip: an "add" tile first, then the photos already on the server
/// (edit mode) and the ones just picked. Removing a server photo calls
/// `DeleteProductMedia`; removing a picked one is local.
class ProductImagesPicker extends StatelessWidget {
  final AddProductController controller;

  const ProductImagesPicker({super.key, required this.controller});

  static const double size = 96;

  /// The server takes one main image plus a media list; eight keeps the
  /// upload small enough to finish on a phone connection.
  static const int maxPhotos = 8;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size,
      child: ObsValueConsumer<List<ProductMediaModel>>(
        observable: controller.existingImagesObs,
        builder: (context, existing) => ObsValueConsumer<List<File>>(
          observable: controller.imagesObs,
          builder: (context, picked) => ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _AddTile(
                onTap: controller.totalImages >= maxPhotos ? null : controller.addImages,
                count: controller.totalImages,
              ),
              // The main image is part of the listing, not of the media list,
              // so it is shown with the rest but cannot be removed on its own.
              if (controller.isEditing &&
                  (controller.editing!.product.mainImage ?? '').trim().isNotEmpty)
                _Tile(
                  child: CachedImage(
                    url: controller.editing!.product.mainImage!,
                    width: size,
                    height: size,
                    fit: BoxFit.cover,
                    haveRadius: false,
                    zoomImage: false,
                  ),
                ),
              for (final image in existing)
                _Tile(
                  child: CachedImage(
                    url: image.path ?? '',
                    width: size,
                    height: size,
                    fit: BoxFit.cover,
                    haveRadius: false,
                    zoomImage: false,
                  ),
                  onRemove: () => controller.removeExistingImage(image),
                ),
              for (var i = 0; i < picked.length; i++)
                _Tile(
                  child: Image.file(picked[i], width: size, height: size, fit: BoxFit.cover),
                  onRemove: () => controller.removeNewImage(i),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AddTile extends StatelessWidget {
  final VoidCallback? onTap;
  final int count;

  const _AddTile({required this.onTap, required this.count});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final enabled = onTap != null;
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 10),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: ProductImagesPicker.size,
          height: ProductImagesPicker.size,
          decoration: BoxDecoration(
            color: enabled ? colors.primarySoft : colors.offWhite,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(
              color: enabled ? colors.primary.withOpacity(0.35) : colors.borderColor,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppIcon(
                AppIcons.camera,
                size: 22,
                color: enabled ? colors.primary : colors.disableGray,
              ),
              const SizedBox(height: 6),
              Text(
                '$count/${ProductImagesPicker.maxPhotos}',
                style: AppTextStyle.s11_w500(color: colors.textColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  final Widget child;
  final VoidCallback? onRemove;

  const _Tile({required this.child, this.onRemove});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 10),
      child: Stack(
        children: [
          ClipRRect(borderRadius: BorderRadius.circular(AppRadius.md), child: child),
          if (onRemove != null)
            PositionedDirectional(
              top: 4,
              end: 4,
              child: Material(
                color: colors.surface.withOpacity(0.94),
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: onRemove,
                  child: SizedBox(
                    width: 26,
                    height: 26,
                    child: Center(child: AppIcon(AppIcons.close, size: 13, color: colors.ink)),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
