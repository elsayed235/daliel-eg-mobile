import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';
import 'package:flutter_tdd/features/auth/presentation/manager/current_loc_cubit/current_loc_cubit.dart';


class SearchParams {
  final String search;
  final bool showLoader;
  String lat = getIt<GlobalContext>().context().read<CurrentLocCubit>().state.lat.toString();
  String lng = getIt<GlobalContext>().context().read<CurrentLocCubit>().state.lng.toString();
  String lang = getIt<GlobalContext>().context().read<DeviceCubit>().state.model.locale.languageCode;

  /// Search radius in km sent to the API (it was always 1000).
  final double distanceKm;

  SearchParams({required this.search, required this.showLoader, this.distanceKm = 1000});

  Map<String, dynamic> toJson()=> {
    if(search != "")"textSearch": search.trim(),
    "distance": distanceKm.round().toString(),
    "lat": lat,
    "lng": lng,
    "lang": lang,
  };
}
