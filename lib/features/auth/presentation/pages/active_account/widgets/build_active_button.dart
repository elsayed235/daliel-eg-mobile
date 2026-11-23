part of 'active_account_widgets_imports.dart';

class BuildActiveButton extends StatelessWidget {
  final ActiveAccountController controller;
  final String rightCode ;
  final String userId ;

  const BuildActiveButton({super.key, required this.controller, required this.rightCode, required this.userId});

  @override
  Widget build(BuildContext context) {
    return BaseBlocBuilder(
      bloc: controller.codeCubit,
      onSuccessWidget: (data) {
        return AbsorbPointer(
          absorbing: !data,
          child: LoadingButton(
              title: Translate.of(context).visLogin,
              onTap: ()=> controller.validateCode(rightCode,userId, context),
              color: !data ? context.colors.greyWhite : context.colors.primary,
              textColor: !data ? context.colors.black : context.colors.white,
              btnKey: controller.btnKey,
              margin: const EdgeInsets.only(top: 40),
              fontSize: 16,
              height: 55),
        );
      },
    );
  }
}
