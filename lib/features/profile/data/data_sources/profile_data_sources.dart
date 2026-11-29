import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/auth/data/models/user_model/user_model.dart';
import 'package:flutter_tdd/features/auth/domain/entities/logout_params.dart';
import 'package:flutter_tdd/features/profile/data/models/settings_model/settings_model.dart';
import 'package:flutter_tdd/features/profile/domain/entities/contact_us_params.dart';
import 'package:flutter_tdd/features/profile/domain/entities/update_profile_params.dart';

import '../models/ad-model/ad_model.dart';
import '../models/subscription_model/subscription_model.dart';

abstract class ProfileDataSources {
  Future<MyResult<UserModel>> profile(UpdateProfileParams params);
  Future<MyResult<String>> logout(LogoutParams params);
  Future<MyResult<String>> deleteAccount(LogoutParams params);
  Future<MyResult<bool>> contactUs (ContactUsParams params);
  Future<MyResult<List<SubscriptionModel>>> getSubscriptions ();
  Future<MyResult<SettingsModel>> getSettings ();
}