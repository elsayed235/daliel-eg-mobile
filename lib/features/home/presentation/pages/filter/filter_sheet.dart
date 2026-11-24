part of 'filter_imports.dart';

/// Bottom sheet with every filter the search supports. Edits a draft and only
/// applies it on "Show results".
Future<SearchFilters?> showSearchFilterSheet(
  BuildContext context, {
  required SearchFilters current,
  required List<CatModel> cats,
}) {
  return showModalBottomSheet<SearchFilters>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: context.colors.surface,
    builder: (_) => _FilterSheet(initial: current, cats: cats),
  );
}

class _FilterSheet extends StatefulWidget {
  final SearchFilters initial;
  final List<CatModel> cats;

  const _FilterSheet({required this.initial, required this.cats});

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late SearchFilters draft = widget.initial;

  void _set(SearchFilters f) {
    HapticFeedback.selectionClick();
    setState(() => draft = f);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    final bottom = MediaQuery.paddingOf(context).bottom;
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.86),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 12, 4),
            child: Row(
              children: [
                Expanded(child: Text(t.filters, style: AppTextStyle.s18_w700(color: colors.ink))),
                TextButton(
                  onPressed: draft.isDefault ? null : () => _set(const SearchFilters()),
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    disabledBackgroundColor: Colors.transparent,
                    foregroundColor: colors.primaryDeep,
                  ),
                  child: Text(t.reset,
                      style: AppTextStyle.s14_w500(color: draft.isDefault ? colors.grey : colors.primaryDeep)),
                ),
              ],
            ),
          ),
          Flexible(
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
              children: [
                _Section(title: t.sort_by),
                _Wrap(children: [
                  for (final s in SearchSort.values)
                    _FilterChip(
                      label: switch (s) {
                        SearchSort.nearest => t.sort_nearest,
                        SearchSort.topRated => t.sort_top_rated,
                        SearchSort.mostViewed => t.sort_most_viewed,
                      },
                      icon: switch (s) {
                        SearchSort.nearest => AppIcons.location,
                        SearchSort.topRated => AppIcons.star,
                        SearchSort.mostViewed => AppIcons.eye,
                      },
                      selected: draft.sort == s,
                      onTap: () => _set(draft.copyWith(sort: s)),
                    ),
                ]),
                _Section(title: t.distance),
                _Wrap(children: [
                  for (final km in SearchFilters.distanceOptions)
                    _FilterChip(
                      label: km == null ? t.any_distance : t.within_km(km.round()),
                      selected: draft.distanceKm == km,
                      onTap: () => _set(draft.copyWith(distanceKm: () => km)),
                    ),
                ]),
                if (widget.cats.isNotEmpty) ...[
                  _Section(title: t.category_label),
                  _Wrap(children: [
                    _FilterChip(
                      label: t.all_categories,
                      icon: AppIcons.grid,
                      selected: draft.catId == null,
                      onTap: () => _set(draft.copyWith(catId: () => null, catName: () => null)),
                    ),
                    for (final cat in widget.cats)
                      _FilterChip(
                        label: cat.name ?? '',
                        icon: CategoryIcons.forName(cat.name) ?? AppIcons.shapes,
                        selected: draft.catId == cat.id,
                        onTap: () => _set(draft.copyWith(catId: () => cat.id, catName: () => cat.name)),
                      ),
                  ]),
                ],
                _Section(title: t.more_options),
                _ToggleRow(
                  icon: AppIcons.medal,
                  label: t.special_only,
                  value: draft.specialOnly,
                  onChanged: (v) => _set(draft.copyWith(specialOnly: v)),
                ),
                _ToggleRow(
                  icon: AppIcons.star,
                  label: t.rating_4_plus,
                  value: draft.rating4Plus,
                  onChanged: (v) => _set(draft.copyWith(rating4Plus: v)),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.fromLTRB(20, 12, 20, 12 + bottom),
            decoration: BoxDecoration(
              color: colors.surface,
              border: Border(top: BorderSide(color: colors.borderColor)),
            ),
            child: FilledButton(
              onPressed: () => Navigator.of(context).pop(draft),
              child: Text(t.show_results),
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;

  const _Section({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 10),
      child: Text(title, style: AppTextStyle.s15_w500(color: context.colors.ink).copyWith(fontWeight: FontWeight.w700)),
    );
  }
}

class _Wrap extends StatelessWidget {
  final List<Widget> children;

  const _Wrap({required this.children});

  @override
  Widget build(BuildContext context) => Wrap(spacing: 8, runSpacing: 8, children: children);
}

/// Pill chip: dark when selected (same language as the home / map chips).
class _FilterChip extends StatelessWidget {
  final String label;
  final String? icon;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({required this.label, required this.selected, required this.onTap, this.icon});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fg = selected ? colors.onInverseSurface : colors.ink;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            color: selected ? colors.inverseSurface : colors.surface,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(color: selected ? colors.inverseSurface : colors.borderColor),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                AppIcon(icon!, size: 16, color: selected ? colors.onInverseSurface : colors.primary),
                const SizedBox(width: 6),
              ],
              Text(label, style: AppTextStyle.s13_w500(color: fg).copyWith(fontWeight: FontWeight.w600, height: 1.2)),
            ],
          ),
        ),
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  final String icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleRow({required this.icon, required this.label, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.md),
      onTap: () => onChanged(!value),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(color: colors.primarySoft, shape: BoxShape.circle),
              alignment: Alignment.center,
              child: AppIcon(icon, size: 18, color: colors.primary),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(label, style: AppTextStyle.s14_w500(color: colors.ink))),
            Switch(value: value, onChanged: onChanged),
          ],
        ),
      ),
    );
  }
}
