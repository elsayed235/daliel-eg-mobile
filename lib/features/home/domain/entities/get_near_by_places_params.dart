import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';
import 'package:flutter_tdd/features/auth/presentation/manager/current_loc_cubit/current_loc_cubit.dart';

class GetNearByPlacesParams {
  double lat = getIt<GlobalContext>().context().read<CurrentLocCubit>().state.lat;
  double lng = getIt<GlobalContext>().context().read<CurrentLocCubit>().state.lng;
  String lang = getIt<GlobalContext>().context().read<DeviceCubit>().state.model.locale.languageCode;
  double distance = 1000;
  bool refresh;

  int pageNumber;

  int pageSize = 50;

  GetNearByPlacesParams({required this.refresh, this.pageNumber = 1});

  String toQueryParams() => "?distance=1000&pageNumber=$pageNumber&pageSize=$pageSize&lat=$lat&lng=$lng&lang=$lang";
}
