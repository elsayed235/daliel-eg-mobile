part of 'filter_imports.dart';

/// Search: focused field on open, discovery (recent searches + categories)
/// before typing, live results with skeletons, filters (sort, distance,
/// category, featured, rating) in a bottom sheet with removable chips.
@RoutePage(name: 'FilterRoute')
class Filter extends StatefulWidget {
  const Filter({super.key});

  @override
  State<Filter> createState() => _FilterState();
}

class _FilterState extends State<Filter> {
  late FilterController controller;

  @override
  void initState() {
    controller = FilterController();
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _SearchHeader(controller: controller),
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: controller.focusNode.unfocus,
                child: ObsValueConsumer<SearchFilters>(
                  observable: controller.filtersObs,
                  builder: (context, filters) => ObsValueConsumer<String>(
                    observable: controller.queryObs,
                    builder: (context, query) {
                      if (query.isEmpty && !filters.canBrowse) return _Discovery(controller: controller);
                      if (query.isNotEmpty && query.length < FilterController.minChars && !filters.canBrowse) {
                        return _Hint(text: Translate.of(context).search_type_more);
                      }
                      return _Results(controller: controller, query: query, filters: filters);
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> _openFilters(BuildContext context, FilterController controller) async {
  controller.focusNode.unfocus();
  final next = await showSearchFilterSheet(
    context,
    current: controller.filters,
    cats: controller.catsRequester.data ?? const [],
  );
  if (next != null) controller.setFilters(next);
}

class _SearchHeader extends StatelessWidget {
  final FilterController controller;

  const _SearchHeader({required this.controller});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(4, 8, 16, 8),
      child: Row(
        children: [
          IconButton(
            tooltip: Translate.of(context).back,
            onPressed: () => AutoRouter.of(context).maybePop(),
            icon: AppIcon(AppIcons.back, size: 22, color: colors.ink),
          ),
          Expanded(
            child: SizedBox(
              height: 48,
              child: TextField(
                controller: controller.filter,
                focusNode: controller.focusNode,
                autofocus: true,
                textInputAction: TextInputAction.search,
                onChanged: controller.onChanged,
                onSubmitted: (_) => controller.submit(context),
                style: AppTextStyle.s15_w500(color: colors.ink).copyWith(fontWeight: FontWeight.w400),
                decoration: InputDecoration(
                  hintText: Translate.of(context).search_hint_home,
                  filled: true,
                  fillColor: colors.surface,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
                  prefixIcon: Padding(
                    padding: const EdgeInsetsDirectional.only(start: 14, end: 8),
                    child: AppIcon(AppIcons.search, size: 19, color: colors.ink),
                  ),
                  prefixIconConstraints: const BoxConstraints(minWidth: 40, minHeight: 40),
                  suffixIcon: ObsValueConsumer<String>(
                    observable: controller.queryObs,
                    builder: (context, q) => q.isEmpty
                        ? const SizedBox.shrink()
                        : IconButton(
                            tooltip: Translate.of(context).clear,
                            onPressed: controller.clear,
                            icon: AppIcon(AppIcons.closeCircle, color: colors.grey, size: 19),
                          ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    borderSide: BorderSide(color: colors.borderColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    borderSide: BorderSide(color: colors.primary, width: 1.4),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          ObsValueConsumer<SearchFilters>(
            observable: controller.filtersObs,
            builder: (context, filters) => _FilterButton(
              count: filters.activeCount,
              onTap: () => _openFilters(context, controller),
            ),
          ),
        ],
      ),
    );
  }
}

/// Round orange filter button with an active-filter count badge.
class _FilterButton extends StatelessWidget {
  final int count;
  final VoidCallback onTap;

  const _FilterButton({required this.count, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      button: true,
      label: Translate.of(context).filters,
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox(
          width: 48,
          height: 48,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: count > 0 ? colors.inverseSurface : colors.primary,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const AppIcon(AppIcons.filter, size: 19, color: Colors.white),
              ),
              if (count > 0)
                PositionedDirectional(
                  top: -2,
                  end: -2,
                  child: Container(
                    width: 20,
                    height: 20,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.primary,
                      shape: BoxShape.circle,
                      border: Border.all(color: colors.background, width: 2),
                    ),
                    child: Text("$count", style: const AppTextStyle.s11_w700(color: Colors.white).copyWith(height: 1)),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Discovery extends StatelessWidget {
  final FilterController controller;

  const _Discovery({required this.controller});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      children: [
        ObsValueConsumer<List<String>>(
          observable: controller.recentObs,
          builder: (context, recent) {
            if (recent.isEmpty) return const SizedBox.shrink();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        Translate.of(context).recent_searches,
                        style: AppTextStyle.s16_w700(color: colors.ink),
                      ),
                    ),
                    TextButton(
                      onPressed: controller.clearRecent,
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        foregroundColor: colors.primaryDeep,
                        minimumSize: const Size(44, 40),
                      ),
                      child: Text(Translate.of(context).clear_all, style: AppTextStyle.s13_w500(color: colors.primaryDeep)),
                    ),
                  ],
                ),
                for (final q in recent)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    leading: AppIcon(AppIcons.history, size: 20, color: colors.grey),
                    title: Text(q, style: AppTextStyle.s14_w400(color: colors.ink)),
                    trailing: IconButton(
                      tooltip: Translate.of(context).clear,
                      onPressed: () => controller.removeRecent(q),
                      icon: AppIcon(AppIcons.close, size: 18, color: colors.grey),
                    ),
                    onTap: () => controller.searchFor(q),
                  ),
                const SizedBox(height: 16),
              ],
            );
          },
        ),
        RequesterConsumer<List<CatModel>>(
          requester: controller.catsRequester,
          loadingBuilder: (_) => const SizedBox.shrink(),
          failureBuilder: (_, __, ___) => const SizedBox.shrink(),
          successBuilder: (context, cats, _) {
            if (cats.isEmpty) return const SizedBox.shrink();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(Translate.of(context).browse_categories, style: AppTextStyle.s16_w700(color: colors.ink)),
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final cat in cats)
                      ActionChip(
                        avatar: AppIcon(CategoryIcons.forName(cat.name) ?? AppIcons.shapes, size: 16, color: colors.primary),
                        label: Text(cat.name ?? ''),
                        labelStyle: AppTextStyle.s13_w500(color: colors.ink),
                        backgroundColor: colors.surface,
                        side: BorderSide(color: colors.borderColor),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
                        onPressed: () => AutoRouter.of(context).push(
                          SubCatsRoute(id: cat.id, name: cat.name ?? '', isSubscribed: cat.isFollow ?? false),
                        ),
                      ),
                  ],
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _Results extends StatelessWidget {
  final FilterController controller;
  final String query;
  final SearchFilters filters;

  const _Results({required this.controller, required this.query, required this.filters});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      children: [
        _ActiveFiltersBar(controller: controller, filters: filters),
        Expanded(
          child: RequesterConsumer<List<PlaceModel>>(
            requester: controller.filterRequester,
            loadingBuilder: (context) => ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              itemCount: 3,
              itemBuilder: (_, __) => const PlaceItemShimmer(allWidth: true),
              separatorBuilder: (_, __) => const SizedBox(height: 14),
            ),
            failureBuilder: (context, error, callback) => Padding(
              padding: const EdgeInsets.only(top: 24),
              child: Align(alignment: Alignment.topCenter, child: SectionErrorView(onRetry: callback)),
            ),
            successBuilder: (context, raw, isLoading) {
              final data = filters.apply(raw);
              if (data.isEmpty) {
                return ListView(
                  keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                  children: [
                    const SizedBox(height: 60),
                    EmptyStateView(
                      icon: AppIcons.searchOff,
                      title: query.isEmpty
                          ? Translate.of(context).no_places_here
                          : "${Translate.of(context).no_results_for} \"$query\"",
                      message: Translate.of(context).try_other_words,
                      actionLabel: filters.activeCount > 0 ? Translate.of(context).reset : null,
                      onAction: filters.activeCount > 0
                          ? () => controller.setFilters(SearchFilters(sort: filters.sort))
                          : null,
                    ),
                  ],
                );
              }
              return ListView.separated(
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                padding: EdgeInsets.fromLTRB(16, 4, 16, 32 + MediaQuery.paddingOf(context).bottom),
                itemCount: data.length + 1,
                separatorBuilder: (_, i) => SizedBox(height: i == 0 ? 10 : 14),
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return Text(
                      "${data.length} ${Translate.of(context).results_label}",
                      style: AppTextStyle.s13_w500(color: colors.textColor),
                    );
                  }
                  final place = data[index - 1];
                  return PlaceItemWidget(
                    key: ValueKey(place.id),
                    isMyPlace: false,
                    onRecallData: () => controller.searchRequest(context),
                    onTap: place.id == null ? null : () => controller.onFavourite(context, place.id!),
                    model: place,
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

/// Horizontal row: sort chip + one removable chip per active filter.
class _ActiveFiltersBar extends StatelessWidget {
  final FilterController controller;
  final SearchFilters filters;

  const _ActiveFiltersBar({required this.controller, required this.filters});

  @override
  Widget build(BuildContext context) {
    final t = Translate.of(context);
    final sortLabel = switch (filters.sort) {
      SearchSort.nearest => t.sort_nearest,
      SearchSort.topRated => t.sort_top_rated,
      SearchSort.mostViewed => t.sort_most_viewed,
    };
    final chips = <Widget>[
      _BarChip(
        label: sortLabel,
        icon: AppIcons.chevronDown,
        trailingIcon: true,
        onTap: () => _openFilters(context, controller),
      ),
      if (filters.distanceKm != null)
        _BarChip(
          label: t.within_km(filters.distanceKm!.round()),
          icon: AppIcons.close,
          active: true,
          trailingIcon: true,
          onTap: () => controller.setFilters(filters.copyWith(distanceKm: () => null)),
        ),
      if (filters.catId != null)
        _BarChip(
          label: filters.catName ?? t.category_label,
          icon: AppIcons.close,
          active: true,
          trailingIcon: true,
          onTap: () => controller.setFilters(filters.copyWith(catId: () => null, catName: () => null)),
        ),
      if (filters.specialOnly)
        _BarChip(
          label: t.special_only,
          icon: AppIcons.close,
          active: true,
          trailingIcon: true,
          onTap: () => controller.setFilters(filters.copyWith(specialOnly: false)),
        ),
      if (filters.rating4Plus)
        _BarChip(
          label: t.rating_4_plus,
          icon: AppIcons.close,
          active: true,
          trailingIcon: true,
          onTap: () => controller.setFilters(filters.copyWith(rating4Plus: false)),
        ),
    ];
    return SizedBox(
      height: 46,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 2, 16, 8),
        scrollDirection: Axis.horizontal,
        itemCount: chips.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) => chips[i],
      ),
    );
  }
}

class _BarChip extends StatelessWidget {
  final String label;
  final String icon;
  final bool active;
  final bool trailingIcon;
  final VoidCallback onTap;

  const _BarChip({
    required this.label,
    required this.icon,
    required this.onTap,
    this.active = false,
    this.trailingIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fg = active ? colors.onInverseSurface : colors.ink;
    return Semantics(
      button: true,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: active ? colors.inverseSurface : colors.surface,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(color: active ? colors.inverseSurface : colors.borderColor),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label, style: AppTextStyle.s13_w500(color: fg).copyWith(fontWeight: FontWeight.w600, height: 1.2)),
              const SizedBox(width: 4),
              AppIcon(icon, size: 15, color: fg),
            ],
          ),
        ),
      ),
    );
  }
}

class _Hint extends StatelessWidget {
  final String text;

  const _Hint({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 40),
      child: Align(
        alignment: Alignment.topCenter,
        child: Text(text, style: AppTextStyle.s14_w400(color: context.colors.textColor)),
      ),
    );
  }
}
