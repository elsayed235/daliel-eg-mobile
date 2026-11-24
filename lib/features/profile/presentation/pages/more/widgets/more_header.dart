part of './more_w_imports.dart';

/// Top of the profile (reference layout): avatar, name and phone with a
/// settings gear, then a compact soft card with the three main shortcuts.
class MoreHeader extends StatelessWidget {
  final MoreController controller;

  const MoreHeader({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    final user = context.watch<UserCubit>().state.model;
    final name = (user?.userName ?? '').trim();
    final contact = [(user?.phone ?? '').trim(), (user?.email ?? '').trim()].firstWhere(
      (e) => e.isNotEmpty,
      orElse: () => '',
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // ---- identity row (tap = edit profile)
        InkWell(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          onTap: () => controller.getMoreItemRoot(context, MoreTabs.editProfile),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                MoreAvatar(name: name),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name.isEmpty ? t.guest : name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.s18_w700(color: colors.ink).copyWith(fontSize: 20, height: 1.3),
                      ),
                      if (contact.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Text(
                              contact,
                              textDirection: TextDirection.ltr,
                              style: AppTextStyle.s13_w500(color: colors.textColor).copyWith(fontWeight: FontWeight.w400),
                            ),
                            const SizedBox(width: 6),
                            AppIcon(AppIcons.edit, size: 13, color: colors.primary),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                IconButton(
                  tooltip: t.settings,
                  onPressed: () => showSettingsSheet(context),
                  icon: AppIcon(AppIcons.settings, size: 24, color: colors.ink),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        // ---- shortcuts card (replaces the reference's promo box)
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: colors.primarySoft,
            borderRadius: BorderRadius.circular(AppRadius.xl),
          ),
          child: Row(
            children: [
              _QuickTile(
                icon: AppIcons.heartFill,
                label: t.favourites,
                onTap: () => controller.getMoreItemRoot(context, MoreTabs.fav),
              ),
              const SizedBox(width: 8),
              _QuickTile(
                icon: AppIcons.store,
                label: t.myPlaces,
                onTap: () => controller.getMoreItemRoot(context, MoreTabs.myPlaces),
              ),
              const SizedBox(width: 8),
              _QuickTile(
                icon: AppIcons.bell,
                label: t.mySubscriptions,
                onTap: () => controller.getMoreItemRoot(context, MoreTabs.subscriptions),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// White tile on the soft card: orange icon disc + label.
class _QuickTile extends StatelessWidget {
  final String icon;
  final String label;
  final VoidCallback onTap;

  const _QuickTile({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Expanded(
      child: Semantics(
        button: true,
        label: label,
        child: Material(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppRadius.md),
            onTap: () {
              HapticFeedback.selectionClick();
              onTap();
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
              child: Column(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(color: colors.primarySoft, shape: BoxShape.circle),
                    alignment: Alignment.center,
                    child: AppIcon(icon, size: 17, color: colors.primary),
                  ),
                  const SizedBox(height: 6),
                  SizedBox(
                    height: 30,
                    child: Text(
                      label,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.s12_w600(color: colors.ink).copyWith(height: 1.25),
                    ),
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
