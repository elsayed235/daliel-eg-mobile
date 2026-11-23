import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';

class ForgetPassParams {
  final String phone;
  String lang = getIt<GlobalContext>().context().read<DeviceCubit>().state.model.locale.languageCode;
  ForgetPassParams({required this.phone});

  Map<String, dynamic> toJson() => {
    "phone": phone,
    "lang": lang
  };
}