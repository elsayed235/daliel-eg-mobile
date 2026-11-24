import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';

/// Terms & Conditions (text lives in the translation files, so it follows
/// the app language). Opened from the profile and the sign-up checkbox.
class TermsConditionsPage extends StatelessWidget {
  const TermsConditionsPage({super.key});

  static Future<void> open(BuildContext context) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const TermsConditionsPage()));

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    final sections = [
      (t.terms_h1, t.terms_b1),
      (t.terms_h2, t.terms_b2),
      (t.terms_h3, t.terms_b3),
      (t.terms_h4, t.terms_b4),
      (t.terms_h5, t.terms_b5),
    ];
    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(centerTitle: false, title: Text(t.terms_conditions)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
        children: [
          Text(t.terms_intro, style: AppTextStyle.s14_w400(color: colors.textColor).copyWith(height: 1.6)),
          const SizedBox(height: 16),
          for (var i = 0; i < sections.length; i++)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: colors.surface, borderRadius: BorderRadius.circular(AppRadius.lg)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 26,
                        height: 26,
                        decoration: BoxDecoration(color: colors.primarySoft, shape: BoxShape.circle),
                        alignment: Alignment.center,
                        child: Text('${i + 1}', style: AppTextStyle.s12_w600(color: colors.primary)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(child: Text(sections[i].$1, style: AppTextStyle.s16_w700(color: colors.ink))),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    sections[i].$2,
                    style: AppTextStyle.s14_w400(color: colors.ink).copyWith(height: 1.7),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
