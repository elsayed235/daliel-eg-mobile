part of 'main_screen_w_imports.dart';

/// Categories as one horizontal row of pill chips ("All" first, dark), like
/// the category filters in the reference designs. Faster to scan than the old
/// 4-column grid and keeps the places above the fold.
class CategoriesSectionWidget extends StatelessWidget {
  final MainScreenController controller;

  /// When false only the chips are built (the pinned header shows its own title).
  final bool showHeader;

  const CategoriesSectionWidget({super.key, required this.controller, this.showHeader = true});

  static const double _height = 42;

  void _openAll(BuildContext context) {
    AutoRouter.of(context).push(AllCatsRoute(cats: controller.catsRequester.data ?? []));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showHeader)
          SectionHeader(
            title: Translate.of(context).browse_categories,
            onSeeAll: () => _openAll(context),
          ),
        SizedBox(
          height: _height,
          child: RequesterConsumer<List<CatModel>>(
            requester: controller.catsRequester,
            successBuilder: (context, data, isLoading) {
              if (data.isEmpty) return const SizedBox.shrink();
              return ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: data.length + 1,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return _CategoryChip(
                      label: Translate.of(context).all_categories,
                      selected: true,
                      icon: const AppIcon(AppIcons.grid, size: 16, color: Colors.white),
                      onTap: () => _openAll(context),
                    );
                  }
                  final cat = data[index - 1];
                  final art = CategoryIcons.artFor(cat.name);
                  return _CategoryChip(
                    label: cat.name ?? "",
                    discColor: CategoryIcons.tintFor(cat.name),
                    // Colored category graphic when we have one, else the uploaded image.
                    icon: art != null
                        ? SvgPicture.asset(art, width: 19, height: 19)
                        : CachedImage(
                      width: 19,
                      height: 19,
                      zoomImage: false,
                      haveRadius: false,
                      fit: BoxFit.contain,
                      bgColor: Colors.transparent,
                      url: cat.img ?? '',
                      placeHolder: AppIcon(AppIcons.shapes, color: context.colors.primary, size: 16),
                    ),
                    onTap: () async {
                      final result = await AutoRouter.of(context).push(
                        SubCatsRoute(id: cat.id, name: cat.name ?? "", isSubscribed: cat.isFollow ?? false),
                      );
                      // true = follow state changed, so categories (isFollow) must refresh too.
                      if (result == true) controller.reCallData();
                    },
                  );
                },
              );
            },
            failureBuilder: (context, error, callback) => SectionErrorView(onRetry: callback, height: _height),
            loadingBuilder: (context) => BaseShimmerWidget(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                physics: const NeverScrollableScrollPhysics(),
                scrollDirection: Axis.horizontal,
                itemCount: 5,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) => SkeletonBox(width: i == 0 ? 72 : 104, height: _height, radius: 100),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}

/// Categories pinned right under the search bar. While the page scrolls the
/// "Browse categories" title slides up and fades out, leaving just the chips
/// stuck below the search; a soft shadow fades in once content passes under.
class CategoriesPinnedDelegate extends SliverPersistentHeaderDelegate {
  final MainScreenController controller;
  final Color background;

  CategoriesPinnedDelegate({required this.controller, required this.background});

  static const double _titleH = 46; // title row ends at 42; chips start 10 below it
  static const double _chipsH = 6 + 42 + 8;

  @override
  double get minExtent => _chipsH;

  @override
  double get maxExtent => _titleH + _chipsH;

  @override
  bool shouldRebuild(covariant CategoriesPinnedDelegate old) => old.background != background;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final colors = context.colors;
    final p = (shrinkOffset / (maxExtent - minExtent)).clamp(0.0, 1.0);
    final titleOpacity = (1 - p * 1.7).clamp(0.0, 1.0);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        color: background,
        boxShadow: overlapsContent
            ? [BoxShadow(color: colors.shadowColor, blurRadius: 14, offset: const Offset(0, 5))]
            : const [],
      ),
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Opacity(
              opacity: titleOpacity,
              child: Transform.translate(
                offset: Offset(0, -14 * p),
                child: SectionHeader(
                  title: Translate.of(context).browse_categories,
                  onSeeAll: () =>
                      AutoRouter.of(context).push(AllCatsRoute(cats: controller.catsRequester.data ?? [])),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: CategoriesSectionWidget(controller: controller, showHeader: false),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final Widget icon;
  final bool selected;
  final Color? discColor;
  final VoidCallback onTap;

  const _CategoryChip({required this.label, required this.icon, required this.onTap, this.selected = false, this.discColor});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return PressableScale(
      onTap: onTap,
      semanticLabel: label,
      child: Container(
        padding: const EdgeInsetsDirectional.fromSTEB(6, 6, 16, 6),
        decoration: BoxDecoration(
          color: selected ? colors.inverseSurface : colors.surface,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: selected ? null : Border.all(color: colors.borderColor),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 30,
              height: 30,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected ? Colors.white.withOpacity(0.12) : (discColor ?? colors.primarySoft),
                shape: BoxShape.circle,
              ),
              child: icon,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              maxLines: 1,
              style: AppTextStyle.s13_w500(color: selected ? colors.onInverseSurface : colors.ink)
                  .copyWith(fontWeight: FontWeight.w600, height: 1.2),
            ),
          ],
        ),
      ),
    );
  }
}
