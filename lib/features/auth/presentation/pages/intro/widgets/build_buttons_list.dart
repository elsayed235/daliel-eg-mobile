part of 'intro_w_imports.dart';

class BuildButtonsList extends StatelessWidget {
  final void Function()? loginWithPhoneTab;
  final void Function()? onRegisterTab;

  const BuildButtonsList({super.key, this.loginWithPhoneTab, this.onRegisterTab});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: FadeSlideIn(
        delay: const Duration(milliseconds: 380),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            BuildLoginButton(title: Translate.of(context).login_with_phone, onTab: loginWithPhoneTab),
            const SizedBox(height: 12),
            BuildRegisterBtn(onRegisterTab: onRegisterTab),
          ],
        ),
      ),
    );
  }
}
