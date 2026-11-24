part of 'main_screen_w_imports.dart';

/// Categories as one horizontal row of pill chips ("All" first, dark), like
/// the category filters in the reference designs. Faster to scan than the old
/// 4-column grid and keeps the places above the fold.
class CategoriesSectionWidget extends StatelessWidget {
  final MainScreenController controller;

  const CategoriesSectionWidget({super.key, required this.controller});

  static const double _height = 46;

  void _openAll(BuildContext context) {
    AutoRouter.of(context).push(AllCatsRoute(cats: controller.catsRequester.data ?? []));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        SectionHeader(
          title: Translate.of(context).browse_categories,
          padding: const EdgeInsetsDirectional.fromSTEB(16, 6, 8, 10),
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
                      icon: const AppIcon(AppIcons.grid, size: 18, color: Colors.white),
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
                        ? SvgPicture.asset(art, width: 22, height: 22)
                        : CachedImage(
                      width: 22,
                      height: 22,
                      zoomImage: false,
                      haveRadius: false,
                      fit: BoxFit.contain,
                      bgColor: Colors.transparent,
                      url: cat.img ?? '',
                      placeHolder: AppIcon(AppIcons.shapes, color: context.colors.primary, size: 18),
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
        const SizedBox(height: 12),
      ],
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
              width: 34,
              height: 34,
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
