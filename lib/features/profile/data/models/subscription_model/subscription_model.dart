import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';
import 'package:flutter_tdd/features/auth/data/models/user_model/user_model.dart';
import 'package:flutter_tdd/features/home/data/models/cat_model/cat_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_model.freezed.dart';
part 'subscription_model.g.dart';



@freezed
class SubscriptionModel with _$SubscriptionModel{
  const SubscriptionModel._();
  @JsonSerializable(explicitToJson: true)
  factory SubscriptionModel({
    required String id,
    int? categoryId,
    CatModel? category,
     int? subCategoryId,
    CatModel ? subCategory,
    required String userId,
    UserModel? user,
    required DateTime createDate
  }) = _SubscriptionModel;


  factory SubscriptionModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionModelFromJson(json);

  String get getCatName{
    if(category != null){
      return category!.localizedName;
    }else{
      return subCategory!.localizedName;
    }
  }


}