part of 'main_screen_w_imports.dart';

/// Top of home: greeting + value proposition. Scrolls away; the search bar
/// below it stays pinned ([HomeSearchBarDelegate]).
class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final hour = DateTime.now().hour;
    final greeting =
        (hour >= 4 && hour < 12) ? Translate.of(context).greeting_morning : Translate.of(context).greeting_evening;

    return Padding(
          padding: EdgeInsets.fromLTRB(16, MediaQuery.paddingOf(context).top + 12, 16, 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: BlocBuilder<UserCubit, UserState>(
                      builder: (context, state) {
                        final name = state.model?.userName.trim().split(' ').first ?? '';
                        return Text(
                          name.isEmpty
                              ? greeting
                              : "$greeting${Localizations.localeOf(context).languageCode == "ar" ? "، " : ", "}$name",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyle.s14_w500(color: colors.textColor),
                        );
                      },
                    ),
                  ),
                  const _HeaderIconButton.addPlace(),
                  const SizedBox(width: 6),
                  const _HeaderIconButton.notifications(),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                Translate.of(context).home_headline,
                style: AppTextStyle.s24_w700(color: colors.ink).copyWith(height: 1.35),
              ),
            ],
          ),
    );
  }
}

/// Round white header action (add place / notifications).
class _HeaderIconButton extends StatelessWidget {
  final bool isNotifications;

  const _HeaderIconButton.addPlace() : isNotifications = false;

  const _HeaderIconButton.notifications() : isNotifications = true;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final auth = context.select<DeviceCubit, bool>((c) => c.state.model.auth);
    final label = isNotifications ? Translate.of(context).notifications : Translate.of(context).add_business_cta;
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
            if (!auth) {
              Utilities.showAuthDialog(context);
            } else if (isNotifications) {
              AutoRouter.of(context).push(const NotificationsRoute());
            } else {
              AutoRouter.of(context).push(const AddPlace());
            }
          },
          child: SizedBox(
            width: 38,
            height: 38,
            child: Center(
              child: isNotifications
                  ? AppIcon(AppIcons.bell, size: 19, color: colors.ink)
                  : AppIcon(AppIcons.locationAdd, size: 19, color: colors.ink),
            ),
          ),
        ),
      ),
    );
  }
}

/// Pinned search bar. Gains a hairline + shadow once content scrolls under
/// it so it reads as elevated.
class HomeSearchBarDelegate extends SliverPersistentHeaderDelegate {
  static const double height = 64;

  /// Passed in so the header repaints when the theme (light / dark) changes;
  /// sliver header delegates don't rebuild on their own.
  final Color background;

  HomeSearchBarDelegate({required this.background});

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  bool shouldRebuild(covariant HomeSearchBarDelegate oldDelegate) => oldDelegate.background != background;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final colors = context.colors;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      // Must paint exactly [height] or the sliver geometry is invalid.
      height: height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background,
        boxShadow: overlapsContent
            ? [BoxShadow(color: colors.shadowColor, blurRadius: 12, offset: const Offset(0, 4))]
            : const [],
      ),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: const HomeSearchBar(),
    );
  }
}

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return PressableScale(
      semanticLabel: Translate.of(context).search_hint_home,
      onTap: () => AutoRouter.of(context).push(const FilterRoute()),
      child: Container(
        height: 48,
        padding: const EdgeInsetsDirectional.only(start: 16, end: 6),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          boxShadow: [BoxShadow(color: colors.shadowColor, blurRadius: 16, offset: const Offset(0, 4))],
        ),
        child: Row(
          children: [
            AppIcon(AppIcons.search, color: colors.ink, size: 19),
            const SizedBox(width: 10),
            Expanded(
              child: RotatingHintText(
                prefix: Translate.of(context).search_prefix,
                words: Translate.of(context)
                    .search_rotating_hints
                    .split(RegExp(r'[،,]'))
                    .map((e) => e.trim())
                    .where((e) => e.isNotEmpty)
                    .toList(),
                style: AppTextStyle.s14_w400(color: colors.grey),
              ),
            ),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: colors.primary,
                shape: BoxShape.circle,
              ),
              child: const AppIcon(AppIcons.filter, color: Colors.white, size: 17),
            ),
          ],
        ),
      ),
    );
  }
}
