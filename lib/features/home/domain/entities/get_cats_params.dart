import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';

class GetCatsParams {
  final bool refresh;
  final String lang =
      getIt<GlobalContext>().context().read<DeviceCubit>().state.model.locale.languageCode;
  final String deviceId;

  GetCatsParams({required this.refresh, required this.deviceId});

  String toQuery() => "deviceId=$deviceId&lang=$lang";
}
