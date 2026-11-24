part of './more_w_imports.dart';

/// Profile hero: dark card with soft orange circles, a large avatar (edit
/// badge), name and phone, an edit pill, and three quick tiles for the most
/// used account sections.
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
    final onDark = colors.onInverseSurface;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: colors.inverseSurface,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.16), blurRadius: 24, offset: const Offset(0, 10))],
      ),
      child: Stack(
        children: [
          // Decorative brand circles (no gradient).
          PositionedDirectional(
            top: -90,
            end: -70,
            child: _Ring(size: 230, color: colors.primary.withOpacity(0.45), width: 1.5),
          ),
          PositionedDirectional(
            top: -50,
            end: -30,
            child: _Ring(size: 150, color: Colors.white.withOpacity(0.08), width: 1.5),
          ),
          PositionedDirectional(
            top: 22,
            end: 26,
            child: _Blob(size: 10, color: colors.primary),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 20, 18, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => controller.getMoreItemRoot(context, MoreTabs.editProfile),
                      child: const MoreAvatar(),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name.isEmpty ? t.guest : name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyle.s18_w700(color: onDark).copyWith(fontSize: 20, height: 1.3),
                          ),
                          if (contact.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(
                              contact,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textDirection: TextDirection.ltr,
                              style: AppTextStyle.s13_w500(color: onDark.withOpacity(0.7))
                                  .copyWith(fontWeight: FontWeight.w400),
                            ),
                          ],
                          const SizedBox(height: 10),
                          EditProfileButton(controller: controller),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Row(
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
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Ring extends StatelessWidget {
  final double size;
  final Color color;
  final double width;

  const _Ring({required this.size, required this.color, required this.width});

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: color, width: width)),
      );
}

class _Blob extends StatelessWidget {
  final double size;
  final Color color;

  const _Blob({required this.size, required this.color});

  @override
  Widget build(BuildContext context) =>
      Container(width: size, height: size, decoration: BoxDecoration(shape: BoxShape.circle, color: color));
}

/// Translucent tile on the dark hero: orange icon disc + label.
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
          color: Colors.white.withOpacity(0.07),
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            onTap: () {
              HapticFeedback.selectionClick();
              onTap();
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
              child: Column(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(color: colors.primary, shape: BoxShape.circle),
                    alignment: Alignment.center,
                    child: AppIcon(icon, size: 18, color: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 30,
                    child: Text(
                      label,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.s12_w600(color: colors.onInverseSurface).copyWith(height: 1.25),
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
