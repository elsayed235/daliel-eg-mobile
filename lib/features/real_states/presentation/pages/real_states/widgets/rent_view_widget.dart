part of 'real_states_w_imports.dart';

class RentViewWidget extends StatefulWidget {
  final RealEStatesController controller;

  const RentViewWidget({super.key, required this.controller});

  @override
  State<RentViewWidget> createState() => _RentViewWidgetState();
}

class _RentViewWidgetState extends State<RentViewWidget> {
  @override
  void initState() {
    widget.controller.getRentRealEState(true);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return RequesterConsumer<List<RealStateModel>>(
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
      successBuilder: (context, data, isLoading) => Visibility(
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
        visible: data.isNotEmpty,
        child: ListView.builder(
          itemCount: data.length,
          padding: const EdgeInsets.only(
            right: 30,
            left: 30,
          ),
          physics: const BouncingScrollPhysics(),
          itemBuilder: (context, index) => RealEStateItemWidget(
            model: data[index],
            onTapEdit: () => widget.controller.getRentRealEState(false),
            onTapDelete: () => widget.controller.confirmDeleteRealEState(
              data[index].id,
              false,
              context,
            ),
            isLastIndex: index == data.length - 1,
          ),
        ),
      ),
      requester: widget.controller.realEStatesRequester,
      loadingBuilder: (BuildContext context) {
        return ListView.separated(
          itemCount: 3,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemBuilder: (context, index) => const PlaceItemShimmer(
            canFavourite: false,
          ),
          separatorBuilder: (context, index) => const SizedBox(
            height: 10,
          ),
        );
      },
    );
  }
}
