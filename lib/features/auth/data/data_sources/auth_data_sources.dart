import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/auth/data/models/forget_pass_model/forget_pass_model.dart';
import 'package:flutter_tdd/features/auth/data/models/user_model/user_model.dart';
import 'package:flutter_tdd/features/auth/domain/entities/change_pass_params.dart';
import 'package:flutter_tdd/features/auth/domain/entities/login_params.dart';
import 'package:flutter_tdd/features/auth/domain/entities/register_params.dart';
import 'package:flutter_tdd/features/auth/domain/entities/reset_password_params.dart';
import 'package:flutter_tdd/features/auth/domain/entities/social_login_params.dart';

import '../../domain/entities/forget_pass_params.dart';

abstract class AuthDataSources {
  Future<MyResult<UserModel>> register(RegisterParams params);
  Future<MyResult<UserModel>> login(LoginParams params);
  Future<MyResult<bool>> changePassword(ChangePassParams params);
  Future<MyResult<ForgetPassModel>> forgetPassword(ForgetPassParams params);
  Future<MyResult<bool>> changePasswordByCode(ResetPasswordParams params);
  Future<MyResult<UserModel>> loginWithSocial(SocialLoginParams params);
}