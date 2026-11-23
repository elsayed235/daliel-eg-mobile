part of 'intro_w_imports.dart';

/// Headline, value proposition and three concrete reasons to sign up.
class BuildAppDiscription extends StatelessWidget {
  const BuildAppDiscription({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    final benefits = [
      (Icons.favorite_rounded, t.benefit_fav),
      (Icons.add_business_rounded, t.benefit_add),
      (Icons.local_offer_rounded, t.benefit_offers),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          FadeSlideIn(
            delay: const Duration(milliseconds: 80),
            child: Text(
              t.welcome,
              textAlign: TextAlign.center,
              style: AppTextStyle.s24_w700(color: colors.ink).copyWith(height: 1.35),
            ),
          ),
          const SizedBox(height: 6),
          FadeSlideIn(
            delay: const Duration(milliseconds: 140),
            child: Text(
              t.intro_subtitle,
              textAlign: TextAlign.center,
              style: AppTextStyle.s15_w500(color: colors.textColor).copyWith(fontWeight: FontWeight.w400, height: 1.5),
            ),
          ),
          const SizedBox(height: 24),
          for (var k = 0; k < benefits.length; k++)
            FadeSlideIn(
              delay: Duration(milliseconds: 200 + 70 * k),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(color: colors.surface, borderRadius: BorderRadius.circular(12)),
                      child: Icon(benefits[k].$1, color: colors.primary, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(benefits[k].$2, style: AppTextStyle.s14_w500(color: colors.ink).copyWith(height: 1.4)),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
