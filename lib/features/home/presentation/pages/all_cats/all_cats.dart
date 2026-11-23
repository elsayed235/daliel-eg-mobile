part of 'all_cats_imports.dart';

@RoutePage(name: "AllCatsRoute")
class AllCats extends StatefulWidget {
  final List<CatModel> cats;

  const AllCats({super.key, required this.cats});

  @override
  State<AllCats> createState() => _AllCatsState();
}

class _AllCatsState extends State<AllCats> {
  late final AllCatsController controller = AllCatsController(widget.cats);

  static const _grid = SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 4,
    mainAxisExtent: 108,
    mainAxisSpacing: 8,
    crossAxisSpacing: 8,
  );

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        leading: IconButton(
          tooltip: Translate.of(context).back,
          onPressed: () => AutoRouter.of(context).maybePop(true),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: Text(Translate.of(context).browse_categories),
      ),
      body: RefreshIndicator(
        color: colors.primary,
        onRefresh: () => controller.catsRequester.request(),
        child: RequesterConsumer<List<CatModel>>(
          requester: controller.catsRequester,
          failureBuilder: (context, error, callback) => ListView(
            children: [const SizedBox(height: 24), SectionErrorView(onRetry: callback)],
          ),
          // Uses the requester's data for both display and taps; the grid used
          // to render `widget.cats` while taps read a different list.
          successBuilder: (context, data, isLoading) => GridView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 32),
            gridDelegate: _grid,
            itemCount: data.length,
            itemBuilder: (context, index) => CatItemWidget(
              cat: data[index],
              onTap: () => controller.onTabOnCategory(data[index].type ?? 0, data, context, index),
            ),
          ),
          loadingBuilder: (BuildContext context) => BaseShimmerWidget(
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 32),
              gridDelegate: _grid,
              itemCount: 16,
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
      ),
    );
  }
}
