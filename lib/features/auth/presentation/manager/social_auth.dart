import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/get_device_id.dart';
import 'package:flutter_tdd/core/helpers/user_services_helper.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/features/auth/domain/entities/social_login_params.dart';
import 'package:flutter_tdd/features/auth/domain/repository/auth_repository.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

/// Google / Apple sign-in. The provider token is sent to the backend's
/// SocialLogin endpoint; on success the user is cached and routed exactly
/// like a normal login.
class SocialAuth {
  SocialAuth._();

  static final GoogleSignIn _google = GoogleSignIn(scopes: const ['email']);

  /// Apple sign-in is offered on iOS only.
  static bool get appleAvailable => Platform.isIOS;

  static Future<void> google(BuildContext context) async {
    try {
      // Always show the account picker (don't silently reuse the last one).
      await _google.signOut();
      final account = await _google.signIn();
      if (account == null) return; // cancelled
      final auth = await account.authentication;
      final token = auth.accessToken ?? auth.idToken ?? '';
      if (!context.mounted) return;
      await _callApi(context, token: token, name: account.displayName ?? '', email: account.email);
    } on PlatformException catch (e) {
      // e.g. code 10 = this app's SHA-1 isn't registered in Firebase.
      log('Google sign-in failed: ${e.code} ${e.message}');
      AppSnackBar.showSimpleToast(msg: Translate.s.social_login_failed);
    }
  }

  static Future<void> apple(BuildContext context) async {
    try {
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [AppleIDAuthorizationScopes.email, AppleIDAuthorizationScopes.fullName],
      );
      final name = [credential.givenName ?? '', credential.familyName ?? ''].where((e) => e.isNotEmpty).join(' ');
      if (!context.mounted) return;
      await _callApi(
        context,
        token: credential.authorizationCode,
        name: name,
        email: credential.email ?? '',
      );
    } on SignInWithAppleAuthorizationException catch (e) {
      if (e.code == AuthorizationErrorCode.canceled) return;
      log('Apple sign-in failed: ${e.code} ${e.message}');
      AppSnackBar.showSimpleToast(msg: Translate.s.social_login_failed);
    } catch (e) {
      log('Apple sign-in failed: $e');
      AppSnackBar.showSimpleToast(msg: Translate.s.social_login_failed);
    }
  }

  static Future<void> _callApi(
    BuildContext context, {
    required String token,
    required String name,
    required String email,
  }) async {
    final params = SocialLoginParams(
      token: token,
      name: name,
      email: email,
      deviceId: await getIt<GetDeviceId>().deviceId ?? '',
      deviceType: Platform.isIOS ? 'ios' : 'android',
      projectName: 'daleel',
      lang: context.mounted ? context.read<DeviceCubit>().state.model.locale.languageCode : 'ar',
    );
    final result = await getIt<AuthRepository>().loginWithSocial(params);
    if (!context.mounted) return;
    result.when(
      isSuccess: (user) => UserServicesHelper().cashAndRoute(context, user, Translate.of(context).loginSuccess, false),
      isError: (error) => AppSnackBar.showSimpleToast(msg: error.message),
    );
  }
}
