part of 'intro_w_imports.dart';

/// Secondary links: language, support, about.
class BuildSupport extends StatelessWidget {
  final ProfileController controller;

  const BuildSupport({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    Widget link(IconData icon, String text, VoidCallback onTap) => TextButton.icon(
          onPressed: onTap,
          style: TextButton.styleFrom(
            backgroundColor: Colors.transparent,
            foregroundColor: colors.textColor,
            minimumSize: const Size(44, 44),
            padding: const EdgeInsets.symmetric(horizontal: 10),
          ),
          icon: Icon(icon, size: 18, color: colors.textColor),
          label: Text(text, style: AppTextStyle.s13_w500(color: colors.textColor)),
        );

    return Wrap(
      alignment: WrapAlignment.center,
      children: [
        ObsValueConsumer<String>(
          observable: controller.langObs,
          builder: (context, lang) => link(
            Icons.language_rounded,
            lang == "ar" ? Translate.of(context).en : Translate.of(context).ar,
            () => controller.confirmChangeLang(context),
          ),
        ),
        link(Icons.support_agent_rounded, Translate.of(context).support,
            () => AutoRouter.of(context).push(const ContactUsRoute())),
        link(Icons.info_outline_rounded, Translate.of(context).whoAreWe, () => AutoRouter.of(context).push(const Terms())),
      ],
    );
  }
}
