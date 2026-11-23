part of 'intro_w_imports.dart';

class BuildSupport extends StatelessWidget {
  final ProfileController controller;

  const BuildSupport({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ObsValueConsumer<String>(
          observable: controller.langObs,
          builder: (context, lang) => GestureDetector(
            onTap: () => controller.confirmChangeLang(context),
            child: Row(
              children: [
                Icon(Icons.language, color: context.colors.primary),
                Gaps.hGap10,
                Text(
                  lang == "ar"
                      ? Translate.of(context).en
                      : Translate.of(context).ar,
                  style: AppTextStyle.s12_w400(
                    color: context.colors.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
        GestureDetector(
          onTap: () => AutoRouter.of(context).push(const ContactUsRoute()),
          child: Row(
            children: [
              Gaps.hGap10,
              Icon(Icons.support, color: context.colors.primary),
              Gaps.hGap10,
              Text(
                Translate.of(context).support,
                style: AppTextStyle.s12_w400(color: context.colors.primary),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () => AutoRouter.of(context).push(const Terms()),
          child: Row(
            children: [
              Gaps.hGap10,
              Icon(Icons.info_outline, color: context.colors.primary),
              Gaps.hGap10,
              Text(
                Translate.of(context).whoAreWe,
                style: AppTextStyle.s12_w400(
                  color: context.colors.primary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
