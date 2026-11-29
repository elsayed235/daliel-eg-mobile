import 'package:flutter/material.dart';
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

    /// Category artwork, always sent by the server (it falls back to its own
    /// default image when the admin uploaded nothing). This is what the UI
    /// draws — there is no local icon table keyed on the category name any
    /// more, so a new category looks right without an app release.
    String? img,

    /// Soft background tint behind [img], as "#RRGGBB".
    String? color,

    /// Display order set in the dashboard; the server already sorts by it.
    @Default(0) int sortOrder,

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

  /// "#FFEDD5" → a Color, or null when the server sent nothing usable, in
  /// which case the caller uses a neutral surface colour.
  Color? get tint {
    final raw = (color ?? '').replaceAll('#', '').trim();
    if (raw.length != 6 && raw.length != 8) return null;
    final value = int.tryParse(raw.length == 6 ? 'FF$raw' : raw, radix: 16);
    return value == null ? null : Color(value);
  }
}
