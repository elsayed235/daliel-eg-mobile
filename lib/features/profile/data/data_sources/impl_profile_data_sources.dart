// ignore_for_file: avoid_dynamic_calls

import 'package:dio/dio.dart';
import 'package:flutter_tdd/core/http/generic_http/api_names.dart';
import 'package:flutter_tdd/core/http/generic_http/generic_http.dart';
import 'package:flutter_tdd/core/http/models/http_request_model.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/auth/data/models/user_model/user_model.dart';
import 'package:flutter_tdd/features/auth/domain/entities/logout_params.dart';
import 'package:flutter_tdd/features/profile/data/data_sources/profile_data_sources.dart';
import 'package:flutter_tdd/features/profile/data/models/settings_model/settings_model.dart';
import 'package:flutter_tdd/features/profile/data/models/subscription_model/subscription_model.dart';
import 'package:flutter_tdd/features/profile/domain/entities/contact_us_params.dart';
import 'package:flutter_tdd/features/profile/domain/entities/update_profile_params.dart';
import 'package:injectable/injectable.dart';

import '../models/ad-model/ad_model.dart';

@Injectable(as: ProfileDataSources)
class ImplProfileDataSources extends ProfileDataSources {
  @override
  Future<MyResult<UserModel>> profile(UpdateProfileParams params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.updateUserData,
      responseType: ResType.model,
      isFormData: true,
      requestMethod: RequestMethod.put,
      requestBody: params.toJson(),
      toJsonFunc: (data) => UserModel.fromJson(data),
      responseKey: (data) => data['data'],
      showLoader: true,
    );
    return await GenericHttpImpl<UserModel>()(model);
  }

  /// Deletes the account on the server. The app then clears the session the
  /// same way it does after logout.
  @override
  Future<MyResult<String>> deleteAccount(LogoutParams params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.deleteAccount + params.toUrl(),
      requestMethod: RequestMethod.delete,
      responseType: ResType.type,
      responseKey: (data) => data['msg'],
      isFormData: false,
      showLoader: true,
    );
    return await GenericHttpImpl<String>().call(model);
  }

  @override
  Future<MyResult<String>> logout(LogoutParams params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.logout + params.toUrl(),
      requestMethod: RequestMethod.delete,
      responseType: ResType.type,
      responseKey: (data) => data['msg'],
      isFormData: false,
      showLoader: true,
    );
    return await GenericHttpImpl<String>().call(model);
  }

  @override
  Future<MyResult<bool>> contactUs(ContactUsParams params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.contactUs,
      requestMethod: RequestMethod.post,
      responseType: ResType.type,
      requestBody: params.toJson(),
      showLoader: true,
      isFormData: true,
    );
    return await GenericHttpImpl<bool>().call(model);
  }

  @override
  Future<MyResult<List<SubscriptionModel>>> getSubscriptions() async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.getSubscriptions,
      requestMethod: RequestMethod.get,
      responseType: ResType.list,
      responseKey: (data) => data["data"]["responseData"],
      showLoader: true,
      toJsonFunc: (json) => List<SubscriptionModel>.from(json.map((x) => SubscriptionModel.fromJson(x))),
    );
    return await GenericHttpImpl<List<SubscriptionModel>>()(model);
  }

  @override
  Future<MyResult<SettingsModel>> getSettings() async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.getSetting,
      requestMethod: RequestMethod.get,
      responseType: ResType.model,
      responseKey: (data) => data["data"],
      showLoader: true,
      toJsonFunc: (json) => SettingsModel.fromJson(json),
    );
    return await GenericHttpImpl<SettingsModel>()(model);
  }
}
