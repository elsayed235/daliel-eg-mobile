part of 'intro_w_imports.dart';
class BuildButtonsList extends StatelessWidget {
  final void Function ()? loginWithPhoneTab ;
  // final void Function ()? loginWithGoogleTab ;
  // final void Function ()? loginWithAppleTab ;
  final void Function ()? onRegisterTab ;

  const BuildButtonsList({super.key, this.loginWithPhoneTab, this.onRegisterTab,});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        children:  [
          // DisableWidget(
          //   isDisable: true,
          //   ignorePointerWhenDisable: true,
          //   ignoring: true,
          //   child: BuildLoginButton(
          //     onTab: loginWithGoogleTab,
          //     title: "Google",
          //     color: context.colors.offWhite,
          //     textColor: context.colors.primary,
          //     img: Res.googleLogo,
          //     isSvg: false,
          //   ),
          // ),
          //  BuildLoginButton(
          //    onTab: loginWithAppleTab,
          //    title: "Apple",
          //   color: context.colors.offWhite,
          //   textColor: context.colors.primary,
          //    img: Res.apple,
          //    isSvg: true,
          // ),
          BuildLoginButton(
            title: Translate.of(context).login_with_phone,
            color:  context.colors.primary,
            textColor: context.colors.white,
            onTab: loginWithPhoneTab,

          ),
           BuildRegisterBtn(onRegisterTab: onRegisterTab,)
        ],
      ),
    );
  }
}
