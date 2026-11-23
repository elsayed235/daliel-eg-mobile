import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';

class ContactUsParams {
  String userName;
  String email ;
  String msg ;
  String lang = getIt<GlobalContext>().context().read<DeviceCubit>().state.model.locale.languageCode;

  ContactUsParams({
    required this.userName,
    required this.email,
    required this.msg,
  });

  Map<String, dynamic> toJson() => {
    'userName': userName,
    'Phone': email,
    'msg': msg,
    'lang': lang
  };
}