part of 'filter_imports.dart';

/// Search: focused field on open, discovery (recent searches + categories)
/// before typing, live results with skeletons, friendly no-results state.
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
                child: ObsValueConsumer<String>(
                  observable: controller.queryObs,
                  builder: (context, query) {
                    if (query.isEmpty) return _Discovery(controller: controller);
                    if (query.length < FilterController.minChars) {
                      return _Hint(text: Translate.of(context).search_type_more);
                    }
                    return _Results(controller: controller, query: query);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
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
            icon: AppIcon(AppIcons.back, color: colors.ink),
          ),
          Expanded(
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
                contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
                prefixIcon: AppIcon(AppIcons.search, color: colors.primary),
                suffixIcon: ObsValueConsumer<String>(
                  observable: controller.queryObs,
                  builder: (context, q) => q.isEmpty
                      ? const SizedBox.shrink()
                      : IconButton(
                          tooltip: Translate.of(context).clear,
                          onPressed: controller.clear,
                          icon: AppIcon(AppIcons.closeCircle, color: colors.grey, size: 20),
                        ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: colors.borderColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: colors.primary, width: 1.4),
                ),
              ),
            ),
          ),
        ],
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
                    leading: AppIcon(AppIcons.history, color: colors.grey),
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

  const _Results({required this.controller, required this.query});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return RequesterConsumer<List<PlaceModel>>(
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
      successBuilder: (context, data, isLoading) {
        if (data.isEmpty) {
          return ListView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            children: [
              const SizedBox(height: 60),
              EmptyStateView(
                icon: AppIcons.searchOff,
                title: "${Translate.of(context).no_results_for} \"$query\"",
                message: Translate.of(context).try_other_words,
              ),
            ],
          );
        }
        return ListView.separated(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
          itemCount: data.length + 1,
          separatorBuilder: (_, i) => SizedBox(height: i == 0 ? 8 : 14),
          itemBuilder: (context, index) {
            if (index == 0) {
              return Text(
                "${data.length} ${Translate.of(context).results_label}",
                style: AppTextStyle.s13_w500(color: colors.textColor),
              );
            }
            final i = index - 1;
            return PlaceItemWidget(
              key: ValueKey(data[i].id),
              isMyPlace: false,
              onRecallData: () => controller.searchRequest(context),
              onTap: () => controller.onFavourite(context, i),
              model: data[i],
            );
          },
        );
      },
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
