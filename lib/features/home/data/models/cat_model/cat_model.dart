import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'cat_model.freezed.dart';
part 'cat_model.g.dart';

@freezed
class CatModel with _$CatModel{
  const CatModel._();
  @JsonSerializable(explicitToJson: true)
  const factory CatModel({
    required int id,
     int? type,
     String? name,
    String? nameAr ,
    String? nameEn,
    String? img,
     bool? isFollow
  }) = _CatModel;


  factory CatModel.fromJson(Map<String, dynamic> json) =>
      _$CatModelFromJson(json);

  String get localizedName  {
    var lang = getIt<GlobalContext>().context().read<DeviceCubit>().state.model.locale.languageCode;
    if(lang == "en"){
      return nameEn ?? "";
    }else {
      return nameAr ?? "";
    }
  }




}