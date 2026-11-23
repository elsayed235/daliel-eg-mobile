part of 'place_details_w_imports.dart';

class PlaceDetailsSuccessStateView extends StatelessWidget {
  final PlaceModel model;
  final PlaceDetailsController controller;
  final int id;
  final bool isMyPlace;

  const PlaceDetailsSuccessStateView({
    super.key,
    required this.model,
    required this.controller,
    required this.id,
    required this.isMyPlace,
  });

  @override
  Widget build(BuildContext context) {
    return ObsValueConsumer<bool>(
        observable: controller.appBarBgObs,
        builder: (context, value) {
          return Column(
            children: [
              _buildAppBar(context),
              Expanded(
                child: SingleChildScrollView(
                  controller: controller.scrollController,
                  padding: const EdgeInsets.only(top: 180),
                  child: Container(
                    decoration: BoxDecoration(
                      color: context.colors.white,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(value ? 0 : 20)),
                    ),
                    child: ObsValueConsumer(
                      observable: controller.tabObs,
                      builder: (context, value) {
                        return Column(
                          children: [
                            PlaceDetailsHeader(controller: controller),
                            TabBarWidget(businessDetailsController: controller),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 30),
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 100),
                                transitionBuilder: (Widget child, Animation<double> animation) {
                                  return ScaleTransition(scale: animation, child: child);
                                },
                                child: _children()[value],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          );
        });
  }

  List<Widget> _children() {
    return [
      Details(model: model, controller: controller),
      // Products(model: model, controller: controller),
      Reviews(comments: model.listComment ?? [], controller: controller, placeId: id, model: model),
      // Images(controller: controller),
      Services(controller: controller),
    ];
  }

  Container _buildAppBar(BuildContext context) {
    final valueColor = controller.appBarBgObs.getValue();
    return Container(
      height: 62,
      alignment: Alignment.center,
      margin: const EdgeInsets.only(top: kToolbarHeight - 28),
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
      decoration: BoxDecoration(
        color: valueColor ? context.colors.white : Colors.transparent,
        border: Border(
          bottom: BorderSide(color: valueColor ? context.colors.greyWhite : Colors.transparent, width: 1),
        ),
      ),
      child: Row(
        children: [
          InkWell(
            onTap: () => AutoRouter.of(context).pop(true),
            child: Icon(
              color: valueColor ? context.colors.black : context.colors.white,
              Icons.arrow_back,
            ),
          ),
          Gaps.hGap16,
          Text(
            "تفاصيل المكان",
            style: AppTextStyle.s18_w600(color: valueColor ? context.colors.black : context.colors.white),
          )
        ],
      ),
    );
  }
}
