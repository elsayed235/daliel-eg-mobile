// ignore_for_file: avoid_dynamic_calls

import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_phoenix/flutter_phoenix.dart';
import 'package:flutter_tdd/core/errors/custom_error.dart';
import 'package:flutter_tdd/core/errors/not_found_error.dart';
import 'package:flutter_tdd/core/errors/unauthorized_error.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';


@lazySingleton
class HandleErrors {
  static DateTime? _lastNetworkToast;

  void catchError(
      {Response? response,
      required Function(dynamic) errorFunc}) {
    if (response == null) {
      log("failed response: no response (offline / timeout)");
      // Home fires ~6 requests at once; show a single friendly toast instead
      // of a burst of "Check Server" messages.
      final now = DateTime.now();
      if (_lastNetworkToast == null || now.difference(_lastNetworkToast!) > const Duration(seconds: 6)) {
        _lastNetworkToast = now;
        AppSnackBar.showSimpleToast(msg: Translate.s.no_internet_connection);
      }
    } else {
      log("failed response ${response.statusCode}");
      log("failed response ${response.data}");
      var data = response.data;
      try {
        if (data is String) data = json.decode(response.data);
        String message = "";
        if(response.statusCode!=422){
          message = errorFunc(data).toString();
        }
        switch (response.statusCode) {
          case 503:
          case 404:
            AppSnackBar.showErrorSnackBar(error: CustomError(msg: message));
            if (message == "Not Authorized") {
              _tokenExpired();
            }
            break;
          case 500:
            AppSnackBar.showErrorSnackBar(error: CustomError(msg: data["msg"]));
            break;
          case 502:
            AppSnackBar.showErrorSnackBar(error: CustomError(msg: "check your request"));
            break;
          case 422:
          case 400:
            if (data["errors"] != null) {
              List<dynamic> errors = data["errors"];
              log("response errors $errors");
              List<String> lst = List<String>.from(data["errors"].map((e) => e["msg"]));
              for (var e in lst) {
                AppSnackBar.showErrorSnackBar(error: CustomError(msg: e));
              }
            } else {
              AppSnackBar.showErrorSnackBar(error: CustomError(msg:  data["msg"]));
            }
            break;
          case 401:
          case 301:
          case 302:
            _tokenExpired();
            break;
        }
      } catch (e) {
        // `data` may be a non-JSON string (e.g. an HTML error page); indexing
        // it here used to throw a second, uncaught exception.
        final msg = data is Map ? data["msg"]?.toString() : null;
        AppSnackBar.showErrorSnackBar(error: CustomError(msg: msg ?? Translate.s.error_general));
      }
    }
  }

  MyResult<Response> statusError(
      Response response, Function(dynamic) errorFunc) {
    if (response.statusCode == 401) {
      return MyResult.isError(UnauthorizedError());
    }else if (response.statusCode == 404) {
      return MyResult.isError(NotFoundError());
    }
    return MyResult.isSuccess(response);
  }

  void _tokenExpired() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove("user");
    // getIt<BuildContext>() was never registered, so this used to crash on 401.
    final context = getIt<GlobalContext>().maybeContext();
    if (context != null && context.mounted) Phoenix.rebirth(context);
  }
}
