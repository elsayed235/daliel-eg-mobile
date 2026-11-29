// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:flutter_tdd/core/helpers/file_service.dart' as _i323;
import 'package:flutter_tdd/core/helpers/get_device_id.dart' as _i337;
import 'package:flutter_tdd/core/helpers/global_context.dart' as _i769;
import 'package:flutter_tdd/core/helpers/global_notification.dart' as _i443;
import 'package:flutter_tdd/core/helpers/loading_helper.dart' as _i934;
import 'package:flutter_tdd/core/helpers/location_service.dart' as _i320;
import 'package:flutter_tdd/core/helpers/psermission_services.dart' as _i577;
import 'package:flutter_tdd/core/helpers/share_services.dart' as _i940;
import 'package:flutter_tdd/core/helpers/shered_pref_services.dart' as _i301;
import 'package:flutter_tdd/core/helpers/user_services_helper.dart' as _i690;
import 'package:flutter_tdd/core/helpers/utilities.dart' as _i652;
import 'package:flutter_tdd/core/http/dio_helper/actions/delete.dart' as _i146;
import 'package:flutter_tdd/core/http/dio_helper/actions/get.dart' as _i687;
import 'package:flutter_tdd/core/http/dio_helper/actions/patch.dart' as _i1065;
import 'package:flutter_tdd/core/http/dio_helper/actions/post.dart' as _i20;
import 'package:flutter_tdd/core/http/dio_helper/actions/put.dart' as _i106;
import 'package:flutter_tdd/core/http/dio_helper/utils/dio_header.dart'
    as _i627;
import 'package:flutter_tdd/core/http/dio_helper/utils/dio_options.dart'
    as _i466;
import 'package:flutter_tdd/core/http/dio_helper/utils/handle_errors.dart'
    as _i974;
import 'package:flutter_tdd/core/http/dio_helper/utils/handle_json_response.dart'
    as _i893;
import 'package:flutter_tdd/core/http/dio_helper/utils/handle_request_body.dart'
    as _i45;
import 'package:flutter_tdd/core/http/generic_http/generic_http.dart' as _i798;
import 'package:flutter_tdd/core/network/network_info.dart' as _i407;
import 'package:flutter_tdd/features/ads/data/data_source/ads_data_source.dart'
    as _i660;
import 'package:flutter_tdd/features/ads/data/data_source/impl_ads_data_source.dart'
    as _i376;
import 'package:flutter_tdd/features/ads/data/repositories/impl_ads_repositories.dart'
    as _i472;
import 'package:flutter_tdd/features/ads/domain/repositories/ads_repositories.dart'
    as _i387;
import 'package:flutter_tdd/features/auth/data/data_sources/auth_data_sources.dart'
    as _i783;
import 'package:flutter_tdd/features/auth/data/data_sources/impl_auth_data_sources.dart'
    as _i904;
import 'package:flutter_tdd/features/auth/data/repository/impl_auth_repository.dart'
    as _i935;
import 'package:flutter_tdd/features/auth/domain/repository/auth_repository.dart'
    as _i82;
import 'package:flutter_tdd/features/general/data/data_sources/general_data_sources.dart'
    as _i780;
import 'package:flutter_tdd/features/general/data/data_sources/impl_general_data_sources.dart'
    as _i677;
import 'package:flutter_tdd/features/general/data/repository/impl_general_repository.dart'
    as _i1044;
import 'package:flutter_tdd/features/general/domain/repository/general_repository.dart'
    as _i658;
import 'package:flutter_tdd/features/home/data/data_sources/home_remote_data_source.dart'
    as _i99;
import 'package:flutter_tdd/features/home/data/data_sources/impl_home_remote_data_source.dart'
    as _i990;
import 'package:flutter_tdd/features/home/data/repositories/impl_home_repository.dart'
    as _i320;
import 'package:flutter_tdd/features/home/domain/repositories/home_repository.dart'
    as _i285;
import 'package:flutter_tdd/features/jobs/data/data_source/impl_jobs_data_source.dart'
    as _i975;
import 'package:flutter_tdd/features/jobs/data/data_source/jobs_data_source.dart'
    as _i718;
import 'package:flutter_tdd/features/jobs/data/repositories/impl_jobs_repositories.dart'
    as _i791;
import 'package:flutter_tdd/features/jobs/domain/repositories/jobs_repositories.dart'
    as _i542;
import 'package:flutter_tdd/features/marketplace/data/data_sources/impl_marketplace_data_sources.dart'
    as _i931;
import 'package:flutter_tdd/features/marketplace/data/data_sources/marketplace_data_sources.dart'
    as _i671;
import 'package:flutter_tdd/features/marketplace/data/repository/impl_marketplace_repository.dart'
    as _i100;
import 'package:flutter_tdd/features/marketplace/domain/repository/marketplace_repository.dart'
    as _i368;
import 'package:flutter_tdd/features/notifications/data/data_sources/impl_notifications_data_sources.dart'
    as _i280;
import 'package:flutter_tdd/features/notifications/data/data_sources/notifications_data_sources.dart'
    as _i201;
import 'package:flutter_tdd/features/notifications/data/repository/impl_notifications_repository.dart'
    as _i732;
import 'package:flutter_tdd/features/notifications/domain/repository/notifications_repository.dart'
    as _i690;
import 'package:flutter_tdd/features/places/data/data_sources/impl_places_data_sources.dart'
    as _i228;
import 'package:flutter_tdd/features/places/data/data_sources/places_data_sources.dart'
    as _i442;
import 'package:flutter_tdd/features/places/data/repostory/impl_places_repository.dart'
    as _i425;
import 'package:flutter_tdd/features/places/domain/repository/places_repositories.dart'
    as _i235;
import 'package:flutter_tdd/features/profile/data/data_sources/impl_profile_data_sources.dart'
    as _i839;
import 'package:flutter_tdd/features/profile/data/data_sources/profile_data_sources.dart'
    as _i810;
import 'package:flutter_tdd/features/profile/data/repository/impl_profile_repository.dart'
    as _i49;
import 'package:flutter_tdd/features/profile/domain/repository/profile_repository.dart'
    as _i944;
import 'package:flutter_tdd/features/real_states/data/data_sources/impl_real_states_data_sources.dart'
    as _i178;
import 'package:flutter_tdd/features/real_states/data/data_sources/real_states_data_sources.dart'
    as _i695;
import 'package:flutter_tdd/features/real_states/data/repository/impl_real_state_repository.dart'
    as _i424;
import 'package:flutter_tdd/features/real_states/domain/repository/real_states_repositrory.dart'
    as _i781;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.factory<_i320.LocationService>(() => _i320.LocationService());
    gh.factory<_i940.ShareServices>(() => _i940.ShareServices());
    gh.factory<_i323.AppFileService>(() => _i323.AppFileService());
    gh.factory<_i690.UserServicesHelper>(() => _i690.UserServicesHelper());
    gh.factory<_i577.PermissionServices>(() => _i577.PermissionServices());
    gh.factory<_i337.GetDeviceId>(() => _i337.GetDeviceId());
    gh.singleton<_i934.LoadingHelper>(() => _i934.LoadingHelper());
    gh.lazySingleton<_i407.NetworkInfoImpl>(() => _i407.NetworkInfoImpl());
    gh.lazySingleton<_i466.DioOptions>(() => _i466.DioOptions());
    gh.lazySingleton<_i974.HandleErrors>(() => _i974.HandleErrors());
    gh.lazySingleton<_i45.HandleRequestBody>(() => _i45.HandleRequestBody());
    gh.lazySingleton<_i893.HandleJsonResponse<dynamic>>(
        () => _i893.HandleJsonResponse<dynamic>());
    gh.lazySingleton<_i627.DioHeader>(() => _i627.DioHeader());
    gh.lazySingleton<_i1065.Patch>(() => _i1065.Patch());
    gh.lazySingleton<_i20.Post>(() => _i20.Post());
    gh.lazySingleton<_i146.Delete>(() => _i146.Delete());
    gh.lazySingleton<_i687.Get>(() => _i687.Get());
    gh.lazySingleton<_i106.Put>(() => _i106.Put());
    gh.lazySingleton<_i798.GenericHttpImpl<dynamic>>(
        () => _i798.GenericHttpImpl<dynamic>());
    gh.lazySingleton<_i769.GlobalContext>(() => _i769.GlobalContext());
    gh.lazySingleton<_i443.GlobalNotification>(
        () => _i443.GlobalNotification());
    gh.lazySingleton<_i301.SharedPrefServices>(
        () => _i301.SharedPrefServices());
    gh.lazySingleton<_i652.Utilities>(() => _i652.Utilities());
    gh.factory<_i99.HomeRemoteDataSource>(
        () => _i990.ImplHomeRemoteDataSource());
    gh.factory<_i542.JobsRepositories>(() => _i791.ImplJobsRepositories());
    gh.factory<_i690.NotificationsRepository>(
        () => _i732.ImplNotificationsRepository());
    gh.factory<_i658.GeneralRepository>(() => _i1044.ImplGeneralRepository());
    gh.factory<_i368.MarketplaceRepository>(
        () => _i100.ImplMarketplaceRepository());
    gh.factory<_i285.HomeRepository>(() => _i320.ImplHomeRepository());
    gh.factory<_i201.NotificationsDataSources>(
        () => _i280.ImplNotificationsDataSources());
    gh.factory<_i235.PlacesRepository>(() => _i425.ImplPlacesRepository());
    gh.factory<_i944.ProfileRepository>(() => _i49.ImplProfileRepository());
    gh.factory<_i660.AdsDataSource>(() => _i376.ImplAdsDataSource());
    gh.factory<_i718.JobsDataSource>(() => _i975.ImplJobsDataSource());
    gh.factory<_i780.GeneralDataSources>(() => _i677.ImplGeneralDataSources());
    gh.factory<_i781.RealStateRepository>(
        () => _i424.ImplRealStateRepository());
    gh.factory<_i783.AuthDataSources>(() => _i904.ImplAuthDataSources());
    gh.factory<_i82.AuthRepository>(() => _i935.ImplAuthRepository());
    gh.factory<_i810.ProfileDataSources>(() => _i839.ImplProfileDataSources());
    gh.factory<_i387.AdsRepositories>(() => _i472.ImplAdsRepositories());
    gh.factory<_i442.PlacesDataSources>(() => _i228.ImplPlacesDataSources());
    gh.factory<_i695.RealStatesDataSources>(
        () => _i178.ImplRealStatesDataSources());
    gh.factory<_i671.MarketplaceDataSources>(
        () => _i931.ImplMarketplaceDataSources());
    return this;
  }
}
