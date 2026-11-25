import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/CachedImage.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';

/// One-photo picker: an "add photo" card that becomes a preview with change
/// and remove badges. Replaces the old text-field-looking "photo" input.
///
/// [networkUrl] is an already-uploaded picture (edit screens); removing a
/// freshly picked file falls back to it.
class SinglePhotoPicker extends StatelessWidget {
  final ObsValue<File?> observable;
  final VoidCallback onPick;
  final String? networkUrl;
  final String? title;

  const SinglePhotoPicker({super.key, required this.observable, required this.onPick, this.networkUrl, this.title});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ObsValueConsumer<File?>(
      observable: observable,
      builder: (context, file) {
        final hasUrl = networkUrl != null && networkUrl!.isNotEmpty;
        if (file == null && !hasUrl) {
          return GestureDetector(
            onTap: onPick,
            child: Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: Border.all(color: colors.borderColor),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(color: colors.primarySoft, shape: BoxShape.circle),
                    alignment: Alignment.center,
                    child: AppIcon(AppIcons.camera, size: 22, color: colors.primary),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title ?? Translate.of(context).placeImage,
                    style: AppTextStyle.s13_w500(color: colors.textColor),
                  ),
                ],
              ),
            ),
          );
        }
        final radius = BorderRadius.circular(AppRadius.md);
        return SizedBox(
          height: 170,
          width: double.infinity,
          child: Stack(
            children: [
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: radius,
                  child: file != null
                      ? Image.file(file, fit: BoxFit.cover)
                      : CachedImage(url: networkUrl!, fit: BoxFit.cover, haveRadius: false),
                ),
              ),
              PositionedDirectional(
                top: 8,
                end: 8,
                child: Row(
                  children: [
                    _badge(AppIcons.camera, onPick),
                    if (file != null) ...[
                      const SizedBox(width: 8),
                      _badge(AppIcons.close, () {
                        observable.setValue(null);
                        observable.refresh();
                      }),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _badge(String icon, VoidCallback onTap) => GestureDetector(
        onTap: onTap,
        child: Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(color: Colors.black.withOpacity(0.55), shape: BoxShape.circle),
          alignment: Alignment.center,
          child: AppIcon(icon, size: 16, color: Colors.white),
        ),
      );
}
