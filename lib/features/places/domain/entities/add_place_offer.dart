import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';

class AddPlaceOfferParams {
   String lang = getIt<GlobalContext>().context().read<DeviceCubit>().state.model.locale.languageCode;
  final File img ;
  final int placeId ;
  final String title ;
  final String period ;

  AddPlaceOfferParams({
    required this.img,
    required this.placeId,
    required this.title,
    required this.period
  });
  Map<String, dynamic> toJson()=> {
    'lang': lang,
    'img': img,
    'placeId': placeId,
    'title': title,
    'period': period
  };

}