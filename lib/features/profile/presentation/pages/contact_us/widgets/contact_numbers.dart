part of 'contact_us_imports.dart';

class ContactNumbersWidget extends StatelessWidget {
  final ContactUsController controller;

  const ContactNumbersWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          Translate.of(context).orViaSocial,
          style: AppTextStyle.s12_w500(color: context.colors.black),
        ),
        const SizedBox(height: 5),
        BaseBlocBuilder(
          bloc: controller.settingBloc,
          onSuccessWidget: (data) => GestureDetector(
            onTap: () => getIt<Utilities>().launchWhatsApp(phone: data.phone),
            child: Container(
              height: 45,
              margin: const EdgeInsets.all(15),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: context.colors.greyWhite),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    data.phone,
                    style: AppTextStyle.s14_w500(
                      color: context.colors.black,
                    ),
                  ),
                  Image.asset(
                    Res.whatsapp,
                    width: 25,
                    height: 25,
                    color: context.colors.primary,
                  )
                ],
              ),
            ),
          ),
          onLoadingWidget: (context) => Container(
            height: 45,
            margin: const EdgeInsets.all(15),
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: context.colors.greyWhite),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const TextShimmer(
                  lineWidthPercent: .5,
                ),
                BaseShimmerWidget(
                  child: Image.asset(
                    Res.whatsapp,
                    width: 25,
                    height: 25,
                    color: context.colors.primary,
                  ),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}
