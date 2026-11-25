import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';

/// Photo picker: an empty "add photos" card, which turns into a horizontal
/// strip of rounded thumbnails (remove badge on each) plus an add tile.
class RealEStateImageWidget extends StatelessWidget {
  final ObsValue<List<File>> observable;
  final void Function() addImage;

  const RealEStateImageWidget({super.key, required this.observable, required this.addImage});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ObsValueConsumer<List<File>>(
      observable: observable,
      builder: (context, files) {
        if (files.isEmpty) {
          return GestureDetector(
            onTap: addImage,
            child: Container(
              height: 112,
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
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(color: colors.primarySoft, shape: BoxShape.circle),
                    alignment: Alignment.center,
                    child: AppIcon(AppIcons.camera, size: 22, color: colors.primary),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    Translate.of(context).realEstateImage,
                    style: AppTextStyle.s13_w500(color: colors.textColor),
                  ),
                ],
              ),
            ),
          );
        }
        return SizedBox(
          height: 92,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: files.length + 1,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, i) {
              if (i == files.length) {
                return GestureDetector(
                  onTap: addImage,
                  child: Container(
                    width: 92,
                    decoration: BoxDecoration(
                      color: colors.primarySoft,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    alignment: Alignment.center,
                    child: AppIcon(AppIcons.plus, size: 26, color: colors.primary),
                  ),
                );
              }
              return Stack(
                children: [
                  Container(
                    width: 92,
                    height: 92,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      image: DecorationImage(fit: BoxFit.cover, image: FileImage(files[i])),
                    ),
                  ),
                  PositionedDirectional(
                    top: 6,
                    end: 6,
                    child: GestureDetector(
                      onTap: () {
                        final value = observable.getValue();
                        value.removeAt(i);
                        observable.setValue(value);
                        observable.refresh();
                      },
                      child: Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(color: Colors.black.withOpacity(0.55), shape: BoxShape.circle),
                        alignment: Alignment.center,
                        child: const AppIcon(AppIcons.close, size: 14, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
