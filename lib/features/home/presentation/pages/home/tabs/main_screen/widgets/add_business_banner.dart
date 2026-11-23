part of 'main_screen_w_imports.dart';

/// Growth CTA for business owners: replaces the old "Buy & Sell – coming
/// soon" card, which was a dead end on the very first screen.
class AddBusinessBanner extends StatelessWidget {
  const AddBusinessBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final auth = context.select<DeviceCubit, bool>((c) => c.state.model.auth);

    void onTap() {
      if (auth) {
        AutoRouter.of(context).push(const AddPlace());
      } else {
        Utilities.showAuthDialog(context);
      }
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 28, 16, 4),
      child: PressableScale(
        onTap: onTap,
        semanticLabel: Translate.of(context).add_business_cta,
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: AlignmentDirectional.topStart,
              end: AlignmentDirectional.bottomEnd,
              colors: [colors.primary, colors.primaryDeep],
            ),
            boxShadow: [
              BoxShadow(color: colors.primary.withOpacity(0.28), blurRadius: 18, offset: const Offset(0, 8)),
            ],
          ),
          child: Stack(
            children: [
              PositionedDirectional(
                end: -18,
                bottom: -22,
                child: Icon(Icons.storefront_rounded, size: 120, color: Colors.white.withOpacity(0.12)),
              ),
              Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      Translate.of(context).add_business_title,
                      style: const AppTextStyle.s18_w700(color: Colors.white).copyWith(height: 1.3),
                    ),
                    const SizedBox(height: 4),
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 72),
                      child: Text(
                        Translate.of(context).add_business_desc,
                        style: AppTextStyle.s13_w500(color: Colors.white.withOpacity(0.92))
                            .copyWith(fontWeight: FontWeight.w400, height: 1.5),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.add_business_rounded, size: 18, color: colors.primaryDeep),
                          const SizedBox(width: 6),
                          Text(
                            Translate.of(context).add_business_cta,
                            style: AppTextStyle.s14_w700(color: colors.primaryDeep).copyWith(height: 1.2),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
