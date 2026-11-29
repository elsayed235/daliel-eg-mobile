import 'dart:io' show Platform;

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_tdd/core/http/generic_http/api_names.dart';
import 'package:flutter_tdd/core/http/generic_http/generic_http.dart';
import 'package:flutter_tdd/core/http/models/http_request_model.dart';

/// Keeps the server's copy of this install's push token current.
///
/// The token used to be sent only at login. Firebase rotates it (app
/// reinstall, restore to a new phone, data cleared), and when it did the
/// server kept the dead one — so notifications aimed at that user simply
/// stopped arriving, silently. Listening to `onTokenRefresh` closes that.
class PushTokenSync {
  PushTokenSync._();

  static bool _listening = false;

  /// Starts after sign-in. Sends the current token once, then again every
  /// time Firebase replaces it.
  static void start() {
    _sendCurrent();
    if (_listening) return;
    _listening = true;
    FirebaseMessaging.instance.onTokenRefresh.listen(_send);
  }

  static Future<void> _sendCurrent() async {
    try {
      final token = await FirebaseMessaging.instance.getToken();
      if (token != null) _send(token);
    } catch (_) {
      // No token available (simulator, permission denied). Nothing to do.
    }
  }

  static void _send(String token) {
    final model = HttpRequestModel(
      url: ApiNames.savePushToken,
      requestMethod: RequestMethod.post,
      responseType: ResType.type,
      isFormData: true,
      showLoader: false,
      silentErrors: true,
      requestBody: {
        "deviceId": token,
        "deviceType": Platform.isIOS ? "ios" : "android",
      },
    );
    // Fire-and-forget: a failed sync must never block the user, and the next
    // launch tries again.
    GenericHttpImpl<bool>().call(model).catchError((_) => null);
  }
}
