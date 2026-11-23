part of 'real_states_w_imports.dart';

class OwnerShipWidget extends StatefulWidget {
  final RealEStatesController controller;

  const OwnerShipWidget({
    super.key,
    required this.controller,
  });

  @override
  State<OwnerShipWidget> createState() => _OwnerShipWidgetState();
}

class _OwnerShipWidgetState extends State<OwnerShipWidget> {
  @override
  void initState() {
    widget.controller.getOwnerRealEState(true);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return RequesterConsumer(
      successBuilder: (context, data, isLoading) => Visibility(
        visible: data.isNotEmpty,
        replacement: Center(
          child: Padding(
            padding: const EdgeInsets.only(top: 250),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  Res.emptyFolder,
                  height: 100,
                  width: 100,
                  color: context.colors.primary,
                ),
                Text(
                  Translate.of(context).no_data,
                  style: AppTextStyle.s16_w400(
                    color: context.colors.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
        child: ListView.builder(
          itemCount: data.length,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          physics: const BouncingScrollPhysics(),
          itemBuilder: (context, index) => RealEStateItemWidget(
            model: data[index],
            onTapEdit: () => widget.controller.getOwnerRealEState(false),
            onTapDelete: () => widget.controller.confirmDeleteRealEState(
              data[index].id,
              true,
              context,
            ), isLastIndex: index == data.length - 1,
          ),
        ),
      ),
      requester: widget.controller.realEStatesRequester,
      failureBuilder: (context, error, callback) {
        return Center(
          child: Column(
            children: [
              Text(
                Translate.of(context).error_BadRequest_Error,
                style: AppTextStyle.s12_w400(
                  color: context.colors.black,
                ),
              ),
              Gaps.vGap12,
              InkWell(
                onTap: () => callback.call(),
                child: Text(
                  Translate.of(context).tryAgain,
                  style: AppTextStyle.s14_w500(
                    color: context.colors.primary,
                  ),
                ),
              )
            ],
          ),
        );
      },
      loadingBuilder: (BuildContext context) {
        return ListView.separated(
          itemCount: 3,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemBuilder: (context, index) => const PlaceItemShimmer(
            canFavourite: false,
          ),
          separatorBuilder: (context, index) => Gaps.vGap12,
        );
      },
    );
  }
}
