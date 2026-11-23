import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';

class ChangePassParams {
  final String oldPass;
  final String newPass;
  String lang = getIt<GlobalContext>().context().read<DeviceCubit>().state.model.locale.languageCode ;

  ChangePassParams({
    required this.oldPass,
    required this.newPass,
  });

  Map<String, dynamic> toJson() {
    return {
      "oldPassword": oldPass.trim(),
      "newPassword": newPass.trim(),
      "lang": lang
    };
  }
}