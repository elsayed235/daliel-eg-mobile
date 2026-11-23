part of 'reviews_w_imports.dart';

class BuildDetailsCard extends StatelessWidget {
  final PlaceModel model;
  final PlaceDetailsController controller;

  const BuildDetailsCard(
      {super.key, required this.model, required this.controller});

  @override
  Widget build(BuildContext context) {
    Size screen = MediaQuery.of(context).size;
    return Container(
      alignment: Alignment.center,
      decoration:
          model.description == null && placeHasSocials(context) == false? null : BoxDecoration(
              border: Border.symmetric(
                horizontal: BorderSide(
                  color: context.colors.greyWhite,
                ),
              ),
            ),
      padding: model.description == null && placeHasSocials(context) == false? const EdgeInsets.all(0): const EdgeInsets.symmetric(horizontal: 0, vertical: 15),
      width: screen.width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (model.description != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Row(
                children: [
                  Text(
                    Translate.of(context).aboutUs,
                    style: AppTextStyle.s14_w500(
                      color: context.colors.black,
                    ),
                  ),
                ],
              ),
            ),
          if (model.description != null)
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Text(
                model.description ?? "",
                style: AppTextStyle.s12_w400(
                  color: context.colors.black,
                ).copyWith(
                  height: 1.5,
                  wordSpacing: 1.5,
                ),
              ),
            ),
          if (model.description != null && placeHasSocials(context))
            Divider(thickness: 1, color: context.colors.greyWhite),
          if(placeHasSocials(context))
            Row(
              children: List.generate(
                controller.socials(model, context).length,
                (index) {
                  var data = controller.socials(model, context)[index];
                  return SocialItemWidget(
                    visible: data.value != null,
                    onTap: data.onTap,
                    image: data.icon,
                    isSvg: data.icon.contains('.svg'),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  bool placeHasSocials(BuildContext context) {
    if (controller.socials(model, context).where((e) => e.value != null).isNotEmpty) {
      return true;
    } else {
      return false;
    }
  }
}
