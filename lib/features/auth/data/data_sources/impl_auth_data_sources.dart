// ignore_for_file: avoid_dynamic_calls

import 'package:flutter_tdd/core/http/generic_http/api_names.dart';
import 'package:flutter_tdd/core/http/generic_http/generic_http.dart';
import 'package:flutter_tdd/core/http/models/http_request_model.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/auth/data/data_sources/auth_data_sources.dart';
import 'package:flutter_tdd/features/auth/data/models/forget_pass_model/forget_pass_model.dart';
import 'package:flutter_tdd/features/auth/data/models/user_model/user_model.dart';
import 'package:flutter_tdd/features/auth/domain/entities/reset_password_params.dart';
import 'package:flutter_tdd/features/auth/domain/entities/social_login_params.dart';
import 'package:flutter_tdd/features/places/domain/entities/add_comment_params.dart';
import 'package:flutter_tdd/features/auth/domain/entities/change_pass_params.dart';
import 'package:flutter_tdd/features/auth/domain/entities/login_params.dart';
import 'package:flutter_tdd/features/auth/domain/entities/logout_params.dart';
import 'package:flutter_tdd/features/auth/domain/entities/register_params.dart';
import 'package:flutter_tdd/features/home/data/models/comment_model/comment_model.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/forget_pass_params.dart';

@Injectable(as: AuthDataSources)
class ImplAuthDataSources extends AuthDataSources {
  @override
  Future<MyResult<UserModel>> register(RegisterParams params)async{
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.register,
      requestMethod: RequestMethod.post,
      responseType: ResType.model,
      requestBody: params.toJson(),
      responseKey: (data) => data['data'],
      showLoader: true,
      isFormData: true,
      toJsonFunc: (json) => UserModel.fromJson(json),
    );
    return await GenericHttpImpl<UserModel>()(model);
  }

  @override
  Future<MyResult<UserModel>> login(LoginParams params) async{
    HttpRequestModel model = HttpRequestModel(
    url: ApiNames.login,
    requestMethod: RequestMethod.post,
    responseType: ResType.model,
    requestBody: params.toJson(),
    responseKey: (data) => data['data'],
    showLoader: true,
    isFormData: true,
    toJsonFunc: (json) => UserModel.fromJson(json),
    );
    return await GenericHttpImpl<UserModel>()(model);
  }

  @override
  Future<MyResult<bool>> changePassword(ChangePassParams params) async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.changePassword,
      requestMethod: RequestMethod.patch,
      responseType: ResType.type,
      requestBody: params.toJson(),
      responseKey: (data) => data['data'] != null,
      showLoader: true,
      isFormData: true,
      toJsonFunc: (json) => UserModel.fromJson(json),
    );
    return await GenericHttpImpl<bool>()(model);
  }

  @override
  Future<MyResult<ForgetPassModel>> forgetPassword(ForgetPassParams params)async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.forgetPass,
      requestMethod: RequestMethod.post,
      responseType: ResType.model,
      toJsonFunc: (data) => ForgetPassModel.fromJson(data),
      requestBody: params.toJson(),
      responseKey: (data) => data['data'],
      showLoader: true,
      isFormData: true,
    );
    return await GenericHttpImpl<ForgetPassModel>()(model);
  }

  @override
  Future<MyResult<UserModel>> loginWithSocial(SocialLoginParams params)async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.socialLogin,
      requestMethod: RequestMethod.post,
      responseType: ResType.model,
      requestBody: params.toJson(),
      responseKey: (data) => data['data'],
      showLoader: true,
      isFormData: true,
    );
    return await GenericHttpImpl<UserModel>()(model);
  }

  @override
  Future<MyResult<bool>> changePasswordByCode(ResetPasswordParams params)async {
    HttpRequestModel model = HttpRequestModel(
      url: ApiNames.forgetPassByCode,
      requestMethod: RequestMethod.patch,
      responseType: ResType.type,
      requestBody: params.toJson(),
      showLoader: true,
      isFormData: true,
    );
    return await GenericHttpImpl<bool>()(model);
  }







}