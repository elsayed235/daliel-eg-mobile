part of 'intro_w_imports.dart';

class BuildRegisterBtn extends StatelessWidget {
  final void Function()? onRegisterTab;

  const BuildRegisterBtn({super.key, this.onRegisterTab});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SizedBox(
      height: 54,
      child: OutlinedButton(
        onPressed: onRegisterTab,
        style: OutlinedButton.styleFrom(
          backgroundColor: colors.surface,
          side: BorderSide(color: colors.borderColor),
        ),
        child: Text.rich(
          TextSpan(
            text: '${Translate.of(context).dontHaveAcc} ',
            style: AppTextStyle.s14_w400(color: colors.textColor),
            children: [
              TextSpan(
                text: Translate.of(context).createAccount,
                style: AppTextStyle.s14_w700(color: colors.primaryDeep),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
