import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/auth/data/data_sources/auth_data_sources.dart';
import 'package:flutter_tdd/features/auth/data/models/forget_pass_model/forget_pass_model.dart';
import 'package:flutter_tdd/features/auth/data/models/user_model/user_model.dart';
import 'package:flutter_tdd/features/auth/domain/entities/forget_pass_params.dart';
import 'package:flutter_tdd/features/auth/domain/entities/change_pass_params.dart';
import 'package:flutter_tdd/features/auth/domain/entities/login_params.dart';
import 'package:flutter_tdd/features/auth/domain/entities/register_params.dart';
import 'package:flutter_tdd/features/auth/domain/entities/reset_password_params.dart';
import 'package:flutter_tdd/features/auth/domain/entities/social_login_params.dart';
import 'package:flutter_tdd/features/auth/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: AuthRepository)
class ImplAuthRepository extends AuthRepository {
  @override
  Future<MyResult<UserModel>> login(LoginParams params) {
    return getIt<AuthDataSources>().login(params);
  }

  @override
  Future<MyResult<UserModel>> register(RegisterParams params) {
    return getIt<AuthDataSources>().register(params);
  }

  @override
  Future<MyResult<bool>> changePassword(ChangePassParams params) {
    return getIt<AuthDataSources>().changePassword(params);
  }

  @override
  Future<MyResult<ForgetPassModel>> forgetPassword(ForgetPassParams params)async {
    return getIt<AuthDataSources>().forgetPassword(params);
  }

  @override
  Future<MyResult<UserModel>> loginWithSocial(SocialLoginParams params)async {
    return getIt<AuthDataSources>().loginWithSocial(params);
  }

  @override
  Future<MyResult<bool>> changePasswordByCode(ResetPasswordParams params) {
    return getIt<AuthDataSources>().changePasswordByCode(params);
  }

}