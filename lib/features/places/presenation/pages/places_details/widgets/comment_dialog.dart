part of 'place_details_w_imports.dart';

class CommentDialog extends StatelessWidget {
  final PlaceDetailsController controller ;
  final int placeId ;
  const CommentDialog({super.key, required this.controller, required this.placeId});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Form(
        key: controller.commentFormKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              margin: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: context.colors.white,
                borderRadius: BorderRadius.circular(15)
              ),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  GenericTextField(
                    contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10).r,
                    controller:controller.commentController,
                    fieldTypes: FieldTypes.rich,
                    type: TextInputType.text,
                    action: TextInputAction.done,
                    max: 4,
                    validate: (value) => value!.validateEmpty(),
                    label: Translate.of(context).comment,
                  ),
                  LoadingButton(
                    borderColor: context.colors.primary,
                    title: Translate.of(context).add,
                    onTap: () => controller.addComment(placeId, context),
                    color: context.colors.primary,
                    textColor: context.colors.white,
                    btnKey: controller.btnKey,
                    fontSize: 14,
                    height: 40.h,
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 20).r,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
