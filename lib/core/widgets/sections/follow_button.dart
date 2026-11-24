import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

/// Follow / Following pill for categories (replaces a tiny text link).
class FollowButton extends StatelessWidget {
  final bool following;
  final VoidCallback onTap;

  const FollowButton({super.key, required this.following, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      button: true,
      toggled: following,
      child: Material(
        color: following ? colors.primarySoft : colors.primary,
        borderRadius: BorderRadius.circular(100),
        child: InkWell(
          borderRadius: BorderRadius.circular(100),
          onTap: () {
            HapticFeedback.lightImpact();
            onTap();
          },
          child: AnimatedSize(
            duration: const Duration(milliseconds: 200),
            child: Container(
              constraints: const BoxConstraints(minHeight: 36),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    transitionBuilder: (c, a) => ScaleTransition(scale: a, child: c),
                    child: AppIcon(
                      following ? AppIcons.bell : AppIcons.bell,
                      key: ValueKey(following),
                      size: 18,
                      color: following ? colors.primaryDeep : Colors.white,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    following ? Translate.of(context).following : Translate.of(context).follow,
                    style: AppTextStyle.s13_w500(color: following ? colors.primaryDeep : Colors.white)
                        .copyWith(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
