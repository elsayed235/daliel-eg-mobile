part of 'profile_imports.dart';

enum IntroScreens { intro, login, register, forget, more }

class ProfileController {
  final ObsValue<IntroScreens> introPageBloc =
      ObsValue.withInit(IntroScreens.intro);
  final ObsValue<String> langObs = ObsValue.withInit("ar");

  void getInitialLang(BuildContext context) {
    var lang = context.read<DeviceCubit>().state.model.locale.languageCode;
    langObs.setValue(lang);
    langObs.refresh();
  }

  void confirmChangeLang(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (context) {
        return ConfirmDialog(
          confirmText: Translate.of(context).areYouSure,
          onPressed: () => onUpdateLang(context),
        );
      },
    );
  }

  void onUpdateLang(BuildContext context) {
    var lang = langObs.getValue();
    String newLang = lang == "ar" ? "en" : "ar";
    langObs.setValue(newLang);
    langObs.refresh();
    context.read<DeviceCubit>().updateLanguage(
          Locale(langObs.getValue()),
        );
    Navigator.of(context).pop();
  }



  // Future<dynamic> signInWithGoogle() async {
  //   try {
  //     final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
  //     final GoogleSignInAuthentication? googleAuth =
  //         await googleUser?.authentication;
  //     final credential = GoogleAuthProvider.credential(
  //       accessToken: googleAuth?.accessToken,
  //       idToken: googleAuth?.idToken,
  //     );
  //     await callSocialLoginWithAPi(
  //       credential.accessToken ?? "",
  //       googleUser?.displayName ?? "",
  //       googleUser?.email ?? "",
  //     );
  //     return await FirebaseAuth.instance.signInWithCredential(credential);
  //   } on Exception catch (e) {
  //     print('exception->$e');
  //   }
  // }

  // Future<void> signInWithApple() async {
  //   try {
  //     final appleCredential = await SignInWithApple.getAppleIDCredential(
  //       scopes: [
  //         AppleIDAuthorizationScopes.email,
  //         AppleIDAuthorizationScopes.fullName,
  //       ],
  //       webAuthenticationOptions: WebAuthenticationOptions(
  //         clientId: 'com.example.clientId', // Replace with your Service ID
  //         redirectUri: Uri.parse(
  //           'https://example.com/callbacks/sign_in_with_apple', // Replace with your Redirect URI
  //         ),
  //       ),
  //     );
  //     final oauthCredential = OAuthProvider("apple.com").credential(
  //       idToken: appleCredential.identityToken,
  //       accessToken: appleCredential.authorizationCode,
  //     );
  //     final authResult =
  //         await FirebaseAuth.instance.signInWithCredential(oauthCredential);
  //     final user = authResult.user;
  //     callSocialLoginWithAPi(oauthCredential.accessToken ?? "",
  //         user?.displayName ?? "", user?.email ?? "");
  //   } catch (e) {
  //     print(e);
  //   }
  // }

  Future<void> callSocialLoginWithAPi(
      String token, String name, String email) async {
    var params = await socialLoginParams(token, name, email);
    var result = await getIt<AuthRepository>().loginWithSocial(params);
    result.when(
      isSuccess: (data) {},
      isError: (error) {},
    );
  }

  Future<SocialLoginParams> socialLoginParams(
    String token,
    String name,
    String email,
  ) async {
    return SocialLoginParams(
      token: token,
      name: name,
      email: email,
      deviceId: await GetDeviceId().deviceId ?? "",
      deviceType: "android",
      projectName: 'daleel',
      lang: getIt<GlobalContext>()
          .context()
          .read<DeviceCubit>()
          .state
          .model
          .locale
          .languageCode,
    );
  }

  List<Widget> introScreens() => [
        Intro(controller: this),
        Login(controller: this),
        Register(controller: this),
        ForgetPassword(onBack: () => onBack()),
        const More(),
      ];

  void onBack() {
    introPageBloc.setValue(IntroScreens.login);
  }

  void onLoginWithEmail(BuildContext context, ProfileController controller) {
    introPageBloc.setValue(IntroScreens.login);
  }

  void onRegisterTab(BuildContext context, ProfileController controller) {
    introPageBloc.setValue(IntroScreens.register);
  }

  void updateLang() async {}
}
