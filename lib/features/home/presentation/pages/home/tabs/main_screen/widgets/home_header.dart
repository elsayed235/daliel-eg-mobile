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

    return Stack(
      children: [
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [colors.primarySoft, colors.background],
              ),
            ),
          ),
        ),
        // Quiet ambient motion behind the greeting.
        Positioned.fill(
          child: AmbientOrbs(
            colors: [
              colors.primary.withOpacity(0.16),
              colors.secondary.withOpacity(0.14),
              colors.primaryLight.withOpacity(0.5),
            ],
          ),
        ),
        Padding(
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
                  const _CityChip(),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                Translate.of(context).home_headline,
                style: AppTextStyle.s24_w700(color: colors.ink).copyWith(height: 1.35),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CityChip extends StatelessWidget {
  const _CityChip();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: colors.primaryLight),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          PulseDot(color: colors.primary, size: 7),
          const SizedBox(width: 2),
          Text(
            Translate.of(context).your_city,
            style: AppTextStyle.s12_w600(color: colors.ink).copyWith(height: 1.2),
          ),
        ],
      ),
    );
  }
}

/// Pinned search bar. Gains a hairline + shadow once content scrolls under
/// it so it reads as elevated.
class HomeSearchBarDelegate extends SliverPersistentHeaderDelegate {
  static const double height = 72;

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  bool shouldRebuild(covariant HomeSearchBarDelegate oldDelegate) => false;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final colors = context.colors;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      decoration: BoxDecoration(
        color: colors.background,
        boxShadow: overlapsContent
            ? [BoxShadow(color: colors.shadowColor, blurRadius: 12, offset: const Offset(0, 4))]
            : const [],
      ),
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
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
        height: 52,
        padding: const EdgeInsetsDirectional.only(start: 14, end: 6),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: colors.borderColor),
          boxShadow: [BoxShadow(color: colors.shadowColor, blurRadius: 10, offset: const Offset(0, 3))],
        ),
        child: Row(
          children: [
            Icon(Icons.search_rounded, color: colors.primary, size: 22),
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
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: colors.primary,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.tune_rounded, color: Colors.white, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}
