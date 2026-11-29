import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/auth/data/models/user_model/user_model.dart';
import 'package:flutter_tdd/features/auth/domain/entities/logout_params.dart';
import 'package:flutter_tdd/features/profile/data/data_sources/profile_data_sources.dart';
import 'package:flutter_tdd/features/profile/data/models/settings_model/settings_model.dart';
import 'package:flutter_tdd/features/profile/domain/entities/contact_us_params.dart';
import 'package:flutter_tdd/features/profile/domain/entities/update_profile_params.dart';
import 'package:flutter_tdd/features/profile/domain/repository/profile_repository.dart';
import 'package:injectable/injectable.dart';

import '../models/subscription_model/subscription_model.dart';

@Injectable(as: ProfileRepository)
class ImplProfileRepository extends ProfileRepository {
  @override
  Future<MyResult<UserModel>> profile(UpdateProfileParams params) async {
    return getIt<ProfileDataSources>().profile(params);
  }

  @override
  Future<MyResult<String>> deleteAccount(LogoutParams params) async {
    return getIt<ProfileDataSources>().deleteAccount(params);
  }

  @override
  Future<MyResult<String>> logout(LogoutParams params)async {
    return getIt<ProfileDataSources>().logout(params);
  }

  @override
  Future<MyResult<bool>> contactUs(ContactUsParams params)async {
    return getIt<ProfileDataSources>().contactUs(params);
  }

  @override
  Future<MyResult<List<SubscriptionModel>>> getSubscriptions()async {
    return getIt<ProfileDataSources>().getSubscriptions();
  }

  @override
  Future<MyResult<SettingsModel>> getSettings() {
    return getIt<ProfileDataSources>().getSettings();
  }
}