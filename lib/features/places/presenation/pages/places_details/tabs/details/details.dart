part of 'details_imports.dart';

class Details extends StatelessWidget {
  final PlaceModel model;
  final PlaceDetailsController controller;

  const Details({super.key, required this.model, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: placeHasDetails(context),
      replacement: Container(
        alignment: Alignment.center,
        margin: const EdgeInsets.only(top: 150.0),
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
              Translate.of(context).no_data,
              style: AppTextStyle.s14_w400(color: context.colors.primary),
            ),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (model.description != null)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            "تفاصيل المكان",
                            style: AppTextStyle.s14_w500(color: context.colors.black),
                          ),
                          Gaps.hGap8,
                          Text(
                            model.catName != null ? "(${model.catName})" : "",
                            style: AppTextStyle.s14_w400(color: context.colors.textColor).copyWith(height: 1.5),
                          ),
                        ],
                      ),
                      Gaps.vGap8,
                      Text(
                        model.description ?? "",
                        style: AppTextStyle.s14_w400(color: context.colors.textColor).copyWith(height: 1.5),
                      ),
                    ],
                  ),
                Gaps.vGap16,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (model.time != null)
                      _buildInfoItem(
                        icon: Res.clock,
                        value: model.time ?? "",
                        title: "المواعيد",
                        context: context,
                      ),
                    _buildInfoItem(
                      icon: Res.visible,
                      value: model.countView.toString(),
                      title: "عدد المشاهدات",
                      context: context,
                    ),
                  ],
                ),
                Gaps.vGap12,
                Row(
                  children: [
                    if (model.phone != null)
                      _buildInfoItem(
                        onTap: () => getIt<Utilities>().launchPhoneCall(model.phone ?? "", context),
                        icon: Res.callIcon,
                        title: "رقم الموبايل",
                        value: model.phone ?? "",
                        context: context,
                      ),
                  ],
                ),
                if (socials(context).isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10, top: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "روابط التواصل",
                                style: AppTextStyle.s16_w600(color: context.colors.black),
                              ),
                            ],
                          ),
                        ),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: List.generate(socials(context).length, (index) {
                            final item = socials(context)[index];
                            return GestureDetector(
                              onTap: item.onTap,
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  color: context.colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: const Color(0xffF2F4F7)),
                                ),
                                child: Visibility(
                                  visible: item.icon.contains("svg"),
                                  replacement: Image.asset(item.icon),
                                  child: SvgPicture.asset(item.icon),
                                ),
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                Gaps.vGap20,
                Text(
                  "العنوان على الخريطة",
                  style: AppTextStyle.s16_w600(color: context.colors.black),
                ),
                Gaps.vGap10,
                ImageMapView(
                  height: 160,
                  longitude: double.parse(model.lng ?? "0"),
                  latitude: double.parse(model.lat ?? "0"),
                ),
                // const SizedBox(height: 8),
                // Row(
                //   children: [
                //     Icon(Icons.location_on, color: context.colors.textColor, size: 18),
                //     const SizedBox(width: 4),
                //     Expanded(
                //       child: Text(
                //         "التنويه، أمام برج هاوس، دمياط الجديدة",
                //         style: AppTextStyle.s14_w400(color: context.colors.textColor),
                //       ),
                //     ),
                //   ],
                // ),
                Gaps.vGap20,
              ],
            ),
          ),
          BaseBlocBuilder<List<ImgModel>>(
            bloc: controller.imagesBloc,
            onLoadingWidget: (context) => Gaps.empty,
            onSuccessWidget: (images) {
              return Visibility(
                visible: images.isNotEmpty,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "الصور",
                            style: AppTextStyle.s16_w600(color: context.colors.black),
                          ),
                        ],
                      ),
                    ),
                    Gaps.vGap10,
                    SizedBox(
                      height: 90,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: images.length,
                        itemBuilder: (context, index) => InkWell(
                          onTap: () => AutoRouter.of(context).push(
                            ImageZoomRoute(images: images.map((e) => e.img).toList(), position: index),
                          ),
                          child: CachedImage(
                            url: images[index].img,
                            height: 90,
                            width: 90,
                            fit: BoxFit.cover,
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        separatorBuilder: (BuildContext context, int index) => Gaps.hGap8,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  List<SocialMediaModel> socials(BuildContext context) => [
        if (model.facebook != null && model.facebook!.isNotEmpty)
          SocialMediaModel(
            icon: Res.facebook,
            value: model.facebook,
            onTap: () => getIt<Utilities>().launchFacebook(model.facebook!, context),
          ),
        if (model.instagram != null && model.instagram!.isNotEmpty)
          SocialMediaModel(
            icon: Res.instagram,
            value: model.instagram,
            onTap: () => getIt<Utilities>().launchInstagram(model.instagram ?? "", context),
          ),
        if (model.shapChat != null && model.shapChat!.isNotEmpty)
          SocialMediaModel(
            icon: Res.snapChat,
            value: model.shapChat,
            onTap: () => getIt<Utilities>().launchSnapchat(model.shapChat ?? "", context),
          ),
        if (model.youtupe != null && model.youtupe!.isNotEmpty)
          SocialMediaModel(
            icon: Res.youtube,
            value: model.youtupe,
            onTap: () => getIt<Utilities>().launchYouTube(model.youtupe ?? "", context),
          ),
        if (model.whatsUp != null && model.whatsUp!.isNotEmpty)
          SocialMediaModel(
            icon: Res.whatsapp,
            value: model.whatsUp,
            onTap: () => getIt<Utilities>().launchWhatsApp(
              phone: model.whatsUp ?? "",
            ),
          ),
        if (model.twitter != null && model.twitter!.isNotEmpty)
          SocialMediaModel(
            icon: Res.twitter,
            value: model.twitter,
            onTap: () => getIt<Utilities>().launchTwitter(model.twitter ?? "", context),
          ),
      ];

  Widget _buildInfoItem({
    required String icon,
    required String title,
    required String value,
    void Function()? onTap,
    required BuildContext context,
  }) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Container(
            height: 32,
            width: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              border: Border.all(color: context.colors.grey.withOpacity(0.3)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: SvgPicture.asset(icon, color: context.colors.textColor),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyle.s12_w400(color: context.colors.grey).copyWith(height: 1.5),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: AppTextStyle.s14_w600(color: context.colors.black).copyWith(height: 1.5),
              ),
            ],
          ),
        ],
      ),
    );
  }

  bool placeHasDetails(BuildContext context) {
    if (controller.socials(model, context).where((e) => e.value != null).isNotEmpty ||
        model.phoneNumbers!.isNotEmpty ||
        model.phone != null ||
        model.description != null ||
        model.description != '') {
      return true;
    } else {
      return false;
    }
  }
}
