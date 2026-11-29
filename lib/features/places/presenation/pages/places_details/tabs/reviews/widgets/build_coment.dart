part of 'review_w_imports.dart';

class BuildComment extends StatelessWidget {
  final CommentModel model;

  /// Shows the reply action; only the place owner gets it.
  final bool canReply;

  /// Called after a reply is saved, so the list can refresh.
  final VoidCallback? onReplied;

  const BuildComment({
    super.key,
    required this.model,
    this.canReply = false,
    this.onReplied,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        border: Border.all(color: context.colors.borderColor),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile Picture
          CachedImage(
            url: model.img ?? "",
            height: 46,
            width: 46,
            fit: BoxFit.cover,
            haveRadius: false,
            boxShape: BoxShape.circle,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            model.userName ?? "",
                            style: AppTextStyle.s14_w500(color: context.colors.black),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            DateFormat.yMd().format(DateTime.parse(model.date)),
                            style: AppTextStyle.s12_w400(color: context.colors.textColor),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 32,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: context.colors.greyWhite),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            (model.rate ?? 0.0).toString(),
                            style: AppTextStyle.s12_w500(color: context.colors.black),
                          ),
                          const SizedBox(width: 4),
                          SvgPicture.asset(Res.starIcon),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  model.comment ?? "",
                  style: AppTextStyle.s14_w400(color: context.colors.grey600).copyWith(height: 1.3),
                ),
                // The owner answering a bad review changes how it reads, so
                // the reply sits with the review rather than somewhere else.
                if ((model.ownerReply ?? "").trim().isNotEmpty)
                  _OwnerReply(reply: model.ownerReply!.trim()),
                if (canReply)
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton(
                      onPressed: () async {
                        final saved = await showReplyToReviewSheet(
                          context,
                          commentId: model.id,
                          existingReply: model.ownerReply,
                        );
                        if (saved == true) onReplied?.call();
                      },
                      child: Text(
                        Translate.of(context).reply_to_review,
                        style: AppTextStyle.s12_w500(color: context.colors.primaryDeep),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The place owner's answer, indented under the review it belongs to.
class _OwnerReply extends StatelessWidget {
  final String reply;

  const _OwnerReply({required this.reply});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: colors.primarySoft,
        borderRadius: BorderRadius.circular(10),
        // A bar down the leading edge reads as "this is a reply" without
        // needing an extra label.
        border: BorderDirectional(
          start: BorderSide(color: colors.primary, width: 3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppIcon(AppIcons.store, size: 14, color: colors.primaryDeep),
              const SizedBox(width: 6),
              Text(
                Translate.of(context).owner_reply,
                style: AppTextStyle.s12_w500(color: colors.primaryDeep)
                    .copyWith(fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            reply,
            style: AppTextStyle.s13_w500(color: colors.ink)
                .copyWith(fontWeight: FontWeight.w400, height: 1.4),
          ),
        ],
      ),
    );
  }
}
