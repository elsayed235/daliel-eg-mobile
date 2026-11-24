import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/features/auth/presentation/manager/social_auth.dart';
import 'package:flutter_tdd/res.dart';

/// "Or sign in with" divider + round outlined provider buttons (auth design).
/// Apple shows on iOS only.
class SocialSignInSection extends StatelessWidget {
  final bool signUp;

  const SocialSignInSection({super.key, this.signUp = false});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Divider(color: colors.borderColor)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                signUp ? t.or_sign_up_with : t.or_sign_in_with,
                style: AppTextStyle.s12_w500(color: colors.textColor),
              ),
            ),
            Expanded(child: Divider(color: colors.borderColor)),
          ],
        ),
        const SizedBox(height: 18),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (SocialAuth.appleAvailable) ...[
              _ProviderButton(
                label: 'Apple',
                onTap: () => SocialAuth.apple(context),
                child: SvgPicture.asset(
                  Res.apple,
                  width: 22,
                  height: 22,
                  colorFilter: ColorFilter.mode(colors.ink, BlendMode.srcIn),
                ),
              ),
              const SizedBox(width: 16),
            ],
            _ProviderButton(
              label: 'Google',
              onTap: () => SocialAuth.google(context),
              child: Image.asset(Res.googleLogo, width: 22, height: 22),
            ),
          ],
        ),
      ],
    );
  }
}

class _ProviderButton extends StatelessWidget {
  final String label;
  final Widget child;
  final VoidCallback onTap;

  const _ProviderButton({required this.label, required this.child, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: colors.surface,
        shape: CircleBorder(side: BorderSide(color: colors.borderColor)),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: () {
            HapticFeedback.selectionClick();
            onTap();
          },
          child: SizedBox(width: 52, height: 52, child: Center(child: child)),
        ),
      ),
    );
  }
}
