import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';

/// "Sign in to continue" prompt, as a bottom sheet in the app's style:
/// icon disc, title, why-line, sign in / create account, not now.
class BuildVisitor extends StatelessWidget {
  const BuildVisitor({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      backgroundColor: context.colors.surface,
      builder: (_) => const BuildVisitor(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(color: colors.primarySoft, shape: BoxShape.circle),
            alignment: Alignment.center,
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(color: colors.primary, shape: BoxShape.circle),
              alignment: Alignment.center,
              child: const AppIcon(AppIcons.lock, size: 24, color: Colors.white),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            t.auth_needed_title,
            textAlign: TextAlign.center,
            style: AppTextStyle.s18_w700(color: colors.ink).copyWith(fontSize: 20),
          ),
          const SizedBox(height: 6),
          Text(
            t.auth_needed_desc,
            textAlign: TextAlign.center,
            style: AppTextStyle.s14_w400(color: colors.textColor).copyWith(height: 1.6),
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            height: AppRadius.buttonHeight,
            child: FilledButton(
              onPressed: () {
                Navigator.pop(context);
                AutoRouter.of(context).push(ProfileRoute(forLogin: true));
              },
              child: Text(t.visLogin),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            height: AppRadius.buttonHeight,
            child: OutlinedButton(
              onPressed: () {
                Navigator.pop(context);
                AutoRouter.of(context).push(ProfileRoute());
              },
              child: Text(t.createAccount),
            ),
          ),
          const SizedBox(height: 4),
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(backgroundColor: Colors.transparent, foregroundColor: colors.textColor),
            child: Text(t.not_now, style: AppTextStyle.s14_w500(color: colors.textColor)),
          ),
        ],
      ),
    );
  }
}
