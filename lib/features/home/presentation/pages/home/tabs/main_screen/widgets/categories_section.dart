part of 'main_screen_w_imports.dart';

/// Categories are the core of a city directory, so they come right after
/// search: 7 most relevant categories + "All" in a 4-column grid.
class CategoriesSectionWidget extends StatelessWidget {
  final MainScreenController controller;

  const CategoriesSectionWidget({super.key, required this.controller});

  static const int _visible = 7;
  static const _grid = SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 4,
    mainAxisExtent: 104,
    mainAxisSpacing: 8,
    crossAxisSpacing: 8,
  );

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
          padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 8, 8),
          onSeeAll: () => _openAll(context),
        ),
        RequesterConsumer<List<CatModel>>(
          requester: controller.catsRequester,
          successBuilder: (context, data, isLoading) {
            if (data.isEmpty) return const SizedBox.shrink();
            final shown = data.take(_visible).toList();
            return GridView(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate: _grid,
              children: [
                for (final cat in shown)
                  CatItemWidget(
                    cat: cat,
                    onTap: () async {
                      final result = await AutoRouter.of(context).push(
                        SubCatsRoute(id: cat.id, name: cat.name ?? "", isSubscribed: cat.isFollow ?? false),
                      );
                      // true = follow state changed, so categories (isFollow) must refresh too.
                      if (result == true) controller.reCallData();
                    },
                  ),
                _AllCategoriesTile(onTap: () => _openAll(context)),
              ],
            );
          },
          failureBuilder: (context, error, callback) => SectionErrorView(onRetry: callback, height: 96),
          loadingBuilder: (context) => BaseShimmerWidget(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate: _grid,
              itemCount: 8,
              itemBuilder: (_, __) => const Column(
                children: [
                  SizedBox(height: 4),
                  SkeletonBox(width: 64, height: 64, radius: 18),
                  SizedBox(height: 8),
                  SkeletonBox(width: 52, height: 10),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _AllCategoriesTile extends StatelessWidget {
  final VoidCallback onTap;

  const _AllCategoriesTile({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return PressableScale(
      onTap: onTap,
      semanticLabel: Translate.of(context).all_categories,
      child: Column(
        children: [
          const SizedBox(height: 4),
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(Icons.grid_view_rounded, color: Colors.white, size: 26),
          ),
          const SizedBox(height: 6),
          Text(
            Translate.of(context).all_categories,
            maxLines: 1,
            style: AppTextStyle.s12_w600(color: colors.ink).copyWith(height: 1.3),
          ),
        ],
      ),
    );
  }
}
