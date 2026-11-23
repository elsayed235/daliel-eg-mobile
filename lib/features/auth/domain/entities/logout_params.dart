
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';
import 'package:get/get.dart';

import '../../../../core/helpers/di.dart';

class LogoutParams {
   String lang = getIt<GlobalContext>().context().read<DeviceCubit>().state.model.locale.languageCode;

  final String? deviceId;

  LogoutParams({
    required this.lang,
    required this.deviceId,
  });

  String toUrl ()=> "?lang=$lang&deviceId=$deviceId";

}
