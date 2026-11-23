part of 'intro_w_imports.dart';

class BuildRegisterBtn extends StatelessWidget {
  final void Function()? onRegisterTab;

  const BuildRegisterBtn({super.key, this.onRegisterTab});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onRegisterTab,
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 50,
        margin: const EdgeInsets.symmetric( vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          color: context.colors.offWhite,
          border: Border.all(
            color: Colors.grey.withOpacity(.4),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              Translate.of(context).dontHaveAcc,
              style: const AppTextStyle.s12_w700(color: Colors.grey),
            ),
            Gaps.vGap8,
            Text(
              Translate.of(context).label_register,
              style: AppTextStyle.s12_w700(color: context.colors.black),
            )
          ],
        ),
      ),
    );
  }
}
