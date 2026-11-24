part of 'place_details_w_imports.dart';

class RateDialog extends StatelessWidget {
  final PlaceDetailsController controller;
  final int placeId;
  final bool isRate;
  final double? rate;

  const RateDialog(
      {super.key,
      required this.controller,
      required this.placeId,
      required this.isRate,
      this.rate});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15).r,
      decoration: BoxDecoration(
        color: context.colors.white,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(20).r,
          topRight: const Radius.circular(20).r,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 15, bottom: 20).r,
              height: 5.h,
              width: 40.w,
              decoration: BoxDecoration(
                color: context.colors.grey.withOpacity(.5),
                borderRadius: BorderRadius.circular(10).r,
              ),
            ),
          ),
          Text(
            Translate.s.add_comment_title,
            style: AppTextStyle.s18_w500(color: context.colors.black),
            textAlign: TextAlign.start,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      if (isRate) {
                        AppSnackBar.showSimpleToast(msg: Translate.of(context).ratePreviously);
                      }
                    },
                    child: RatingBar.builder(
                      initialRating: isRate ? rate ?? 0 : 0,
                      minRating: 1,
                      direction: Axis.horizontal,
                      allowHalfRating: false,
                      glow: false,
                      itemCount: 5,
                      itemSize: 40,
                      ignoreGestures: isRate,
                      unratedColor: context.colors.greyWhite,
                      itemBuilder: (context, _) => const AppIcon(
                        AppIcons.starFill,
                        color: Colors.amber,
                        size: 20,
                      ),
                      onRatingUpdate: (newRating) {
                        controller.rateObs.setValue(newRating.toInt());
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            Translate.s.add_a_comment,
            style: AppTextStyle.s14_w500(color: context.colors.black),
            textAlign: TextAlign.start,
          ),
          GenericTextField(
            fieldTypes: FieldTypes.rich,
            type: TextInputType.multiline,
            max: 6,
            action: TextInputAction.newline,
            controller: controller.commentController,
            validate: (value) => value!.noValidate(),
            fillColor: context.colors.white,
            hint: Translate.of(context).description,
            margin: const EdgeInsets.only(bottom: 10, top: 5),
          ),
          ObsValueConsumer(
            observable: controller.loadingObs,
            builder: (context, value) => LoadingButton(
              borderColor: context.colors.primary,
              title: Translate.of(context).add,
              onTap: () {
                if (isRate) {
                  if (controller.commentController.text.isNotEmpty) {
                    controller.addComment(placeId, context);
                  }
                } else {
                  controller.addRate(placeId, context, isRate);
                }
              },
              color: context.colors.primary,
              textColor: context.colors.white,
              btnKey: controller.btnKey,
              fontSize: 14,
              height: 40.h,
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 20).r,
              child: value ? const CupertinoActivityIndicator() : null,
            ),
          ),
        ],
      ),
    );
  }
}
