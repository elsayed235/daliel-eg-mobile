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

    // White card: copy + orange pill on one side, a thin orange divider and
    // the shop illustration on the other (from the mockup).
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
      child: PressableScale(
        onTap: onTap,
        semanticLabel: Translate.of(context).add_business_cta,
        child: Container(
          padding: const EdgeInsets.fromLTRB(18, 16, 16, 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.xl),
            color: colors.surface,
            boxShadow: [BoxShadow(color: colors.shadowColor, blurRadius: 12, offset: const Offset(0, 4))],
          ),
          child: IntrinsicHeight(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        Translate.of(context).add_business_title,
                        style: AppTextStyle.s18_w700(color: colors.ink).copyWith(height: 1.3),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        Translate.of(context).add_business_desc,
                        style: AppTextStyle.s13_w500(color: colors.textColor)
                            .copyWith(fontWeight: FontWeight.w400, height: 1.5),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                        decoration: BoxDecoration(
                          color: colors.primary,
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const AppIcon(AppIcons.storeAdd, size: 18, color: Colors.white),
                            const SizedBox(width: 6),
                            Text(
                              Translate.of(context).add_business_cta,
                              style: const AppTextStyle.s14_w700(color: Colors.white).copyWith(height: 1.2),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 1.5,
                  margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  color: colors.primary,
                ),
                const AppIcon('assets/icons/categories_color/store-front.svg', size: 76),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
