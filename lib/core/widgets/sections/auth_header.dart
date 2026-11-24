import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/motion.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

/// Auth screens (sign in / create account / verify): centered title and a
/// short grey subtitle, as in the auth design.
class AuthHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? subtitleWidget;

  const AuthHeader({super.key, required this.title, this.subtitle, this.subtitleWidget});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return FadeSlideIn(
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyle.s24_w700(color: colors.ink).copyWith(height: 1.3),
          ),
          if (subtitle != null || subtitleWidget != null) ...[
            const SizedBox(height: 6),
            subtitleWidget ??
                Text(
                  subtitle!,
                  textAlign: TextAlign.center,
                  style: AppTextStyle.s13_w500(color: colors.textColor).copyWith(fontWeight: FontWeight.w400, height: 1.5),
                ),
          ],
        ],
      ),
    );
  }
}

/// Field label above an input.
class FieldLabel extends StatelessWidget {
  final String text;

  const FieldLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 2),
      child: Text(text, style: AppTextStyle.s13_w500(color: context.colors.ink)),
    );
  }
}

/// Shared look of auth inputs: soft grey fill, no border, 10px radius.
class AuthFieldStyle {
  AuthFieldStyle._();

  static const radius = BorderRadius.all(Radius.circular(10));
  static const padding = EdgeInsets.symmetric(horizontal: 14, vertical: 13);

  static Color fill(BuildContext context) => context.colors.offWhite;
}

/// "Text? Link" footer line with an underlined brand-coloured link.
class AuthFooterLink extends StatelessWidget {
  final String text;
  final String link;
  final VoidCallback? onTap;

  const AuthFooterLink({super.key, required this.text, required this.link, this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Center(
      child: TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(backgroundColor: Colors.transparent, minimumSize: const Size(44, 44)),
        child: Text.rich(
          TextSpan(
            text: '$text ',
            style: AppTextStyle.s13_w500(color: colors.textColor).copyWith(fontWeight: FontWeight.w400),
            children: [
              TextSpan(
                text: link,
                style: AppTextStyle.s13_w500(color: colors.primary).copyWith(
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.underline,
                  decorationColor: colors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
