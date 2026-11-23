import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';
import 'package:flutter_tdd/features/auth/presentation/manager/current_loc_cubit/current_loc_cubit.dart';

class GetLatestPlacesParams {
  double lat = getIt<GlobalContext>().context().read<CurrentLocCubit>().state.lat;
  double lng = getIt<GlobalContext>().context().read<CurrentLocCubit>().state.lng;
  String lang = getIt<GlobalContext>().context().read<DeviceCubit>().state.model.locale.languageCode;
  double distance = 1000;
  int pageKey;

  bool refresh;

  GetLatestPlacesParams({required this.refresh, this.pageKey = 1});

  String toQueryParams() => "?distance=1000&lat=$lat&lng=$lng&currentPage=$pageKey&lang=$lang";
}
