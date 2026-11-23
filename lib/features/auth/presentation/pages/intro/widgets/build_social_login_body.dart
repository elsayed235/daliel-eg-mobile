part of 'intro_w_imports.dart';

class BuildSocialLoginBody extends StatelessWidget {
  final ProfileController controller;

  const BuildSocialLoginBody({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListView(
      // Room for the floating bottom navigation bar.
      padding: const EdgeInsets.only(bottom: 120),
      children: [
        const Center(child: BuildLogo()),
        const BuildAppDiscription(),
        const SizedBox(height: 20),
        BuildButtonsList(
          loginWithPhoneTab: () => controller.onLoginWithEmail(context, controller),
          onRegisterTab: () => controller.onRegisterTab(context, controller),
        ),
        const SizedBox(height: 24),
        BuildSupport(controller: controller),
      ],
    );
  }
}
