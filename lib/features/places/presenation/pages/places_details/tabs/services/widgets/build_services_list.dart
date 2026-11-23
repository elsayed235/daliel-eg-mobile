part of 'servies_w_imports.dart';

class BuildServicesList extends StatelessWidget {
  final PlaceDetailsController controller;

  const BuildServicesList({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: BaseBlocBuilder<List<OfferModel>>(
        bloc: controller.offersBloc,
        onLoadingWidget: (context) => const Padding(
          padding: EdgeInsets.only(top: 180),
          child: Center(child: CircularProgressIndicator()),
        ),
        onSuccessWidget: (offers) => Visibility(
          visible: offers.isNotEmpty,
          replacement: _buildEmptyView(context),
          child: StaggeredGrid.count(
            crossAxisCount: 4,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            children: List.generate(offers.length, (index) {
              return StaggeredGridTile.count(
                crossAxisCellCount: _getCrossAxisCount(index),
                mainAxisCellCount: _getMainAxisCount(index),
                child: OfferWidget(model: offers[index]),
              );
            }),
          ),
        ),
      ),
    );
  }

  int _getCrossAxisCount(int index) {
    return [0, 1].contains(index) ? 2 : 4;
  }

  int _getMainAxisCount(int index) {
    return [0, 1, 2].contains(index) ? 2 : 2;
  }

  Container _buildEmptyView(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      margin: const EdgeInsets.only(top: 150.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            Res.emptyFolder,
            color: context.colors.primary,
            height: 100,
            width: 100,
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            Translate.of(context).noOffers,
            style: AppTextStyle.s14_w400(color: context.colors.primary),
          ),
        ],
      ),
    );
  }
}
