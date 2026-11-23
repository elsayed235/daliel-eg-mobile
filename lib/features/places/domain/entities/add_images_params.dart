import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';

class AddImagesParams {
  final List<File> images;

  final int placeId;
  String lang = getIt<GlobalContext>()
      .context()
      .read<DeviceCubit>()
      .state
      .model
      .locale
      .languageCode;

  AddImagesParams({required this.images, required this.placeId});

  Map<String, dynamic> toJson() => {
        "img": images,
        "placeId": placeId,
        "lang": lang,
      };
}
