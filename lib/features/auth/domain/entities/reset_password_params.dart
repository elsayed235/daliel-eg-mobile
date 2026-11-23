import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';

import '../../../../core/bloc/device_cubit/device_cubit.dart';

class ResetPasswordParams {
  final String userId;

  final String code;

  final String newPassword;

  final String lang = getIt<GlobalContext>()
      .context()
      .read<DeviceCubit>()
      .state
      .model
      .locale
      .languageCode;

  ResetPasswordParams({
    required this.userId,
    required this.code,
    required this.newPassword,
  });

  Map<String, dynamic> toJson() {
    return {
      "userId": userId,
      "code": code,
      "newPassword": newPassword,
      "lang": lang
    };
  }
}
