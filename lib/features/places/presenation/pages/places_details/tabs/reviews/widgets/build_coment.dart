part of 'review_w_imports.dart';

class BuildComment extends StatelessWidget {
  final CommentModel model;

  const BuildComment({super.key, required this.model});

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
              ],
            ),
          ),
        ],
      ),
    );
  }
}
