part of 'settings_w_imports.dart';
class LangCard extends StatelessWidget {
  final Lang lang ;
  final VoidCallback onRefresh ;


  const LangCard({super.key, required this.lang, required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
      onTap: () => onRefresh.call(),
      child: Container(
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.all(15),
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          border: Border.all(color: lang.selected ? context.colors.primary : context.colors.greyWhite),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Text(
              lang.name,
              style: AppTextStyle.s12_w500(color: context.colors.primary),
            ),
            const Spacer(),
            Visibility(
              visible: lang.selected,
              child: AppIcon(
                AppIcons.check,
                color: context.colors.primary,
                size: 18,
              ),
            )
          ],
        ),
      ),
    );
  }
}
