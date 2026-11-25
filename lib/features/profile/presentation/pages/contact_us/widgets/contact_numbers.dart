part of 'contact_us_imports.dart';

class ContactNumbersWidget extends StatelessWidget {
  final ContactUsController controller;

  const ContactNumbersWidget({super.key, required this.controller});

  Widget _card(BuildContext context, {required Widget number, required Widget icon, VoidCallback? onTap}) {
    final colors = context.colors;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 60,
        padding: const EdgeInsetsDirectional.only(start: 16, end: 12),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(color: colors.primarySoft, shape: BoxShape.circle),
              alignment: Alignment.center,
              child: icon,
            ),
            const SizedBox(width: 12),
            Expanded(child: Align(alignment: AlignmentDirectional.centerStart, child: number)),
            AppIcon(AppIcons.chevronForward, size: 18, color: colors.grey),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      children: [
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(child: Divider(color: colors.borderColor)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(Translate.of(context).orViaSocial, style: AppTextStyle.s12_w500(color: colors.textColor)),
            ),
            Expanded(child: Divider(color: colors.borderColor)),
          ],
        ),
        const SizedBox(height: 14),
        BaseBlocBuilder(
          bloc: controller.settingBloc,
          onSuccessWidget: (data) => _card(
            context,
            onTap: () => getIt<Utilities>().launchWhatsApp(phone: data.phone),
            number: Text(data.phone, style: AppTextStyle.s15_w500(color: colors.ink).copyWith(fontWeight: FontWeight.w600)),
            icon: Image.asset(Res.whatsapp, width: 22, height: 22, color: colors.primary),
          ),
          onLoadingWidget: (context) => _card(
            context,
            number: const BaseShimmerWidget(child: SkeletonBox(width: 140, height: 14, radius: 7)),
            icon: Image.asset(Res.whatsapp, width: 22, height: 22, color: colors.primary),
          ),
        ),
      ],
    );
  }
}
