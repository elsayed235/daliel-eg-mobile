part of 'fac_w_imports.dart';
class SectionCardWidget extends StatelessWidget {
  const SectionCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsetsDirectional.only(
        end: 10.w,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 11.h,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: context.colors.blueGrey,
      ),
      child: Text(
        "Section",
        style: AppTextStyle.s12_w500(color: context.colors.primary),
      ),
    );
  }
}
