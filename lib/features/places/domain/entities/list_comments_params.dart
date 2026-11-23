import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';

class ListCommentsParams {
  final int placeId;
  final String lang = getIt<GlobalContext>().context().read<DeviceCubit>().state.model.locale.languageCode;

  ListCommentsParams({required this.placeId, });
  String toQuery ()=>"?placeId=$placeId&lang=$lang";
}