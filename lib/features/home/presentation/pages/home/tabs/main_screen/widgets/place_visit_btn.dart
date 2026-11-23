part of 'main_screen_w_imports.dart';

class PlaceVisitBtn extends StatelessWidget {
  final PlaceModel? model;
  final VoidCallback? reCallData;

  final bool isMyPlace;

  const PlaceVisitBtn({super.key, required this.model, this.reCallData, required this.isMyPlace});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        var data = await AutoRouter.of(context).push(PlaceDetailsRoute(id: model!.id!, isMyPlace: isMyPlace));
        if (data != null) {
          reCallData?.call();
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        alignment: Alignment.center,
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          color: context.colors.primary,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Text(
          Translate.of(context).visit,
          style: AppTextStyle.s16_w400(
            color: context.colors.white,
          ),
        ),
      ),
    );
  }
}
