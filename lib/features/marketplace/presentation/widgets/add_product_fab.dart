import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/core/widgets/sections/pressable_scale.dart';

/// "Add a listing" pill.
///
/// Not a `FloatingActionButton.extended`: the app theme forces `CircleBorder`
/// on every FAB, which squeezed the extended one into a 56dp circle and left
/// its label hanging outside the orange. This is a plain pill, so it keeps its
/// shape whatever the theme says.
class AddProductFab extends StatelessWidget {
  final VoidCallback onTap;

  const AddProductFab({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final label = Translate.of(context).market_add_product;
    return PressableScale(
      onTap: onTap,
      semanticLabel: label,
      child: Container(
        height: 52,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: colors.primary,
          borderRadius: BorderRadius.circular(999),
          boxShadow: [
            BoxShadow(
              color: colors.primary.withValues(alpha: 0.35),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AppIcon(AppIcons.plus, size: 17, color: Colors.white),
            const SizedBox(width: 8),
            Text(
              label,
              style: AppTextStyle.s14_w600(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
