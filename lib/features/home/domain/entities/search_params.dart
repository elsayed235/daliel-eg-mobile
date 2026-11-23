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

  SearchParams({required this.search, required this.showLoader});

  Map<String, dynamic> toJson()=> {
    if(search != "")"textSearch": search.trim(),
    "distance":"1000",
    "lat": lat,
    "lng": lng,
    "lang": lang,
  };
}
