part of 'place_details_w_imports.dart';

class DeliveryItem extends StatelessWidget {
  final PlaceModel model;

  const DeliveryItem({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => getIt<Utilities>().launchPhoneCall(model.phone ?? model.phoneNumbers?.firstOrNull ?? "", context),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        width: MediaQuery.of(context).size.width,
        child: Column(
          children: [
            Row(
              children: [
                CachedImage(
                  url: model.img??'',
                  width: 50,
                  height: 50,
                  boxShape: BoxShape.circle,
                  haveRadius: false,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        model.name,
                        style: AppTextStyle.s14_w500(
                          color: context.colors.black,
                        ),
                      ),
                      Gaps.vGap12,
                      Text(
                        model.phone ?? model.phoneNumbers?.firstOrNull.toString() ?? "",
                        style: AppTextStyle.s14_w500(
                          color: context.colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const AppIcon(AppIcons.call),
                  onPressed: () => getIt<Utilities>().launchPhoneCall(model.phone ?? model.phoneNumbers?.firstOrNull ?? "", context),
                  color: context.colors.primary,
                ),
              ],
            ),
            Divider(
              thickness: 1.2,
              color: context.colors.selectedCard,
            )
          ],
        ),
      ),
    );
  }
}
