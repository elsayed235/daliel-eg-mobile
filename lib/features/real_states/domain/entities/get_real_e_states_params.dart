import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';
import 'package:flutter_tdd/features/auth/presentation/manager/current_loc_cubit/current_loc_cubit.dart';

class GetRealEStateParams {
  int? type;
  bool? isFurnishedApartment;
  String lat = getIt<GlobalContext>()
      .context()
      .read<CurrentLocCubit>()
      .state
      .lat
      .toString();
  String lng = getIt<GlobalContext>()
      .context()
      .read<CurrentLocCubit>()
      .state
      .lng
      .toString();
  String lang = getIt<GlobalContext>()
      .context()
      .read<DeviceCubit>()
      .state
      .model
      .locale
      .languageCode;

  GetRealEStateParams({
    this.type,
     this.isFurnishedApartment,
  });

  Map<String, dynamic> toJson() => {
        if (type != null) "Type": type,
        if (isFurnishedApartment != null)"IsFurnishedApartment": isFurnishedApartment,
        "Lat": lat,
        "Lng": lng,
        "lang": lang
      };
}
