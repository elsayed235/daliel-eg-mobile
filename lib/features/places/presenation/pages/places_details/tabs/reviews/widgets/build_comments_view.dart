part of 'review_w_imports.dart';

class BuildCommentView extends StatelessWidget {
  final PlaceDetailsController controller;
  final int placeId;

  const BuildCommentView({
    super.key,
    required this.controller,
    required this.placeId,
  });

  /// True when the signed-in user owns this place, so only they are offered
  /// the reply action. The server checks it again anyway.
  bool _ownsPlace(BuildContext context) {
    final userId = context.read<UserCubit>().state.model?.id ?? "";
    final ownerId = controller.getPlacesByIdRequester.data?.userId ?? "";
    return userId.isNotEmpty && userId == ownerId;
  }

  @override
  Widget build(BuildContext context) {
    return BaseBlocBuilder<List<CommentModel>>(
      bloc: controller.commentsBloc,
      onLoadingWidget: (context) {
        return const Padding(
          padding: EdgeInsets.only(top: 120.0),
          child: Center(child: CircularProgressIndicator()),
        );
      },
      onSuccessWidget: (comments) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                Translate.s.user_comments,
                style: AppTextStyle.s14_w500(color: context.colors.black),
              ),
              GestureDetector(
                onTap: () => controller.showRateCommentDialog(context),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Row(
                    children: [
                      SvgPicture.asset(Res.addComment),
                      Gaps.hGap5,
                      Text(
                        Translate.s.add_a_comment,
                        style: AppTextStyle.s14_w500(color: context.colors.primary),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Gaps.vGap15,
          Visibility(
            visible: comments.isNotEmpty,
            replacement: _buildEmptyView(context),
            child: Column(
              children: List.generate(
                comments.length,
                (index) => BuildComment(
                  model: comments[index],
                  // Ownership is read from the loaded place rather than
                  // threaded down through the tabs.
                  canReply: _ownsPlace(context),
                  onReplied: () => controller.getListComment(placeId),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Container _buildEmptyView(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      margin: const EdgeInsets.only(top: 80.0),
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
          Gaps.vGap10,
          Text(
            Translate.of(context).noReviews,
            style: AppTextStyle.s14_w500(color: context.colors.primary),
          ),
        ],
      ),
    );
  }
}
