// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter_tdd/core/helpers/file_service.dart' as _i5;
import 'package:flutter_tdd/core/helpers/get_device_id.dart' as _i8;
import 'package:flutter_tdd/core/helpers/global_context.dart' as _i22;
import 'package:flutter_tdd/core/helpers/global_notification.dart' as _i23;
import 'package:flutter_tdd/core/helpers/loading_helper.dart' as _i9;
import 'package:flutter_tdd/core/helpers/location_service.dart' as _i3;
import 'package:flutter_tdd/core/helpers/psermission_services.dart' as _i7;
import 'package:flutter_tdd/core/helpers/share_services.dart' as _i4;
import 'package:flutter_tdd/core/helpers/shered_pref_services.dart' as _i24;
import 'package:flutter_tdd/core/helpers/user_services_helper.dart' as _i6;
import 'package:flutter_tdd/core/helpers/utilities.dart' as _i25;
import 'package:flutter_tdd/core/http/dio_helper/actions/delete.dart' as _i18;
import 'package:flutter_tdd/core/http/dio_helper/actions/get.dart' as _i19;
import 'package:flutter_tdd/core/http/dio_helper/actions/patch.dart' as _i16;
import 'package:flutter_tdd/core/http/dio_helper/actions/post.dart' as _i17;
import 'package:flutter_tdd/core/http/dio_helper/actions/put.dart' as _i20;
import 'package:flutter_tdd/core/http/dio_helper/utils/dio_header.dart' as _i15;
import 'package:flutter_tdd/core/http/dio_helper/utils/dio_options.dart'
    as _i11;
import 'package:flutter_tdd/core/http/dio_helper/utils/handle_errors.dart'
    as _i12;
import 'package:flutter_tdd/core/http/dio_helper/utils/handle_json_response.dart'
    as _i14;
import 'package:flutter_tdd/core/http/dio_helper/utils/handle_request_body.dart'
    as _i13;
import 'package:flutter_tdd/core/http/generic_http/generic_http.dart' as _i21;
import 'package:flutter_tdd/core/network/network_info.dart' as _i10;
import 'package:flutter_tdd/features/ads/data/data_source/ads_data_source.dart'
    as _i42;
import 'package:flutter_tdd/features/ads/data/data_source/impl_ads_data_source.dart'
    as _i43;
import 'package:flutter_tdd/features/ads/data/repositories/impl_ads_repositories.dart'
    as _i57;
import 'package:flutter_tdd/features/ads/domain/repositories/ads_repositories.dart'
    as _i56;
import 'package:flutter_tdd/features/auth/data/data_sources/auth_data_sources.dart'
    as _i50;
import 'package:flutter_tdd/features/auth/data/data_sources/impl_auth_data_sources.dart'
    as _i51;
import 'package:flutter_tdd/features/auth/data/repository/impl_auth_repository.dart'
    as _i53;
import 'package:flutter_tdd/features/auth/domain/repository/auth_repository.dart'
    as _i52;
import 'package:flutter_tdd/features/general/data/data_sources/general_data_sources.dart'
    as _i46;
import 'package:flutter_tdd/features/general/data/data_sources/impl_general_data_sources.dart'
    as _i47;
import 'package:flutter_tdd/features/general/data/repository/impl_general_repository.dart'
    as _i33;
import 'package:flutter_tdd/features/general/domain/repository/general_repository.dart'
    as _i32;
import 'package:flutter_tdd/features/home/data/data_sources/home_remote_data_source.dart'
    as _i26;
import 'package:flutter_tdd/features/home/data/data_sources/impl_home_remote_data_source.dart'
    as _i27;
import 'package:flutter_tdd/features/home/data/repositories/impl_home_repository.dart'
    as _i35;
import 'package:flutter_tdd/features/home/domain/repositories/home_repository.dart'
    as _i34;
import 'package:flutter_tdd/features/jobs/data/data_source/impl_jobs_data_source.dart'
    as _i45;
import 'package:flutter_tdd/features/jobs/data/data_source/jobs_data_source.dart'
    as _i44;
import 'package:flutter_tdd/features/jobs/data/repositories/impl_jobs_repositories.dart'
    as _i29;
import 'package:flutter_tdd/features/jobs/domain/repositories/jobs_repositories.dart'
    as _i28;
import 'package:flutter_tdd/features/notifications/data/data_sources/impl_notifications_data_sources.dart'
    as _i37;
import 'package:flutter_tdd/features/notifications/data/data_sources/notifications_data_sources.dart'
    as _i36;
import 'package:flutter_tdd/features/notifications/data/repository/impl_notifications_repository.dart'
    as _i31;
import 'package:flutter_tdd/features/notifications/domain/repository/notifications_repository.dart'
    as _i30;
import 'package:flutter_tdd/features/places/data/data_sources/impl_places_data_sources.dart'
    as _i59;
import 'package:flutter_tdd/features/places/data/data_sources/places_data_sources.dart'
    as _i58;
import 'package:flutter_tdd/features/places/data/repostory/impl_places_repository.dart'
    as _i39;
import 'package:flutter_tdd/features/places/domain/repository/places_repositories.dart'
    as _i38;
import 'package:flutter_tdd/features/profile/data/data_sources/impl_profile_data_sources.dart'
    as _i55;
import 'package:flutter_tdd/features/profile/data/data_sources/profile_data_sources.dart'
    as _i54;
import 'package:flutter_tdd/features/profile/data/repository/impl_profile_repository.dart'
    as _i41;
import 'package:flutter_tdd/features/profile/domain/repository/profile_repository.dart'
    as _i40;
import 'package:flutter_tdd/features/real_states/data/data_sources/impl_real_states_data_sources.dart'
    as _i61;
import 'package:flutter_tdd/features/real_states/data/data_sources/real_states_data_sources.dart'
    as _i60;
import 'package:flutter_tdd/features/real_states/data/repository/impl_real_state_repository.dart'
    as _i49;
import 'package:flutter_tdd/features/real_states/domain/repository/real_states_repositrory.dart'
    as _i48;
import 'package:get_it/get_it.dart' as _i1;
import 'package:injectable/injectable.dart' as _i2;

extension GetItInjectableX on _i1.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i1.GetIt init({
    String? environment,
    _i2.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i2.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.factory<_i3.LocationService>(() => _i3.LocationService());
    gh.factory<_i4.ShareServices>(() => _i4.ShareServices());
    gh.factory<_i5.AppFileService>(() => _i5.AppFileService());
    gh.factory<_i6.UserServicesHelper>(() => _i6.UserServicesHelper());
    gh.factory<_i7.PermissionServices>(() => _i7.PermissionServices());
    gh.factory<_i8.GetDeviceId>(() => _i8.GetDeviceId());
    gh.singleton<_i9.LoadingHelper>(() => _i9.LoadingHelper());
    gh.lazySingleton<_i10.NetworkInfoImpl>(() => _i10.NetworkInfoImpl());
    gh.lazySingleton<_i11.DioOptions>(() => _i11.DioOptions());
    gh.lazySingleton<_i12.HandleErrors>(() => _i12.HandleErrors());
    gh.lazySingleton<_i13.HandleRequestBody>(() => _i13.HandleRequestBody());
    gh.lazySingleton<_i14.HandleJsonResponse<dynamic>>(
        () => _i14.HandleJsonResponse<dynamic>());
    gh.lazySingleton<_i15.DioHeader>(() => _i15.DioHeader());
    gh.lazySingleton<_i16.Patch>(() => _i16.Patch());
    gh.lazySingleton<_i17.Post>(() => _i17.Post());
    gh.lazySingleton<_i18.Delete>(() => _i18.Delete());
    gh.lazySingleton<_i19.Get>(() => _i19.Get());
    gh.lazySingleton<_i20.Put>(() => _i20.Put());
    gh.lazySingleton<_i21.GenericHttpImpl<dynamic>>(
        () => _i21.GenericHttpImpl<dynamic>());
    gh.lazySingleton<_i22.GlobalContext>(() => _i22.GlobalContext());
    gh.lazySingleton<_i23.GlobalNotification>(() => _i23.GlobalNotification());
    gh.lazySingleton<_i24.SharedPrefServices>(() => _i24.SharedPrefServices());
    gh.lazySingleton<_i25.Utilities>(() => _i25.Utilities());
    gh.factory<_i26.HomeRemoteDataSource>(
        () => _i27.ImplHomeRemoteDataSource());
    gh.factory<_i28.JobsRepositories>(() => _i29.ImplJobsRepositories());
    gh.factory<_i30.NotificationsRepository>(
        () => _i31.ImplNotificationsRepository());
    gh.factory<_i32.GeneralRepository>(() => _i33.ImplGeneralRepository());
    gh.factory<_i34.HomeRepository>(() => _i35.ImplHomeRepository());
    gh.factory<_i36.NotificationsDataSources>(
        () => _i37.ImplNotificationsDataSources());
    gh.factory<_i38.PlacesRepository>(() => _i39.ImplPlacesRepository());
    gh.factory<_i40.ProfileRepository>(() => _i41.ImplProfileRepository());
    gh.factory<_i42.AdsDataSource>(() => _i43.ImplAdsDataSource());
    gh.factory<_i44.JobsDataSource>(() => _i45.ImplJobsDataSource());
    gh.factory<_i46.GeneralDataSources>(() => _i47.ImplGeneralDataSources());
    gh.factory<_i48.RealStateRepository>(() => _i49.ImplRealStateRepository());
    gh.factory<_i50.AuthDataSources>(() => _i51.ImplAuthDataSources());
    gh.factory<_i52.AuthRepository>(() => _i53.ImplAuthRepository());
    gh.factory<_i54.ProfileDataSources>(() => _i55.ImplProfileDataSources());
    gh.factory<_i56.AdsRepositories>(() => _i57.ImplAdsRepositories());
    gh.factory<_i58.PlacesDataSources>(() => _i59.ImplPlacesDataSources());
    gh.factory<_i60.RealStatesDataSources>(
        () => _i61.ImplRealStatesDataSources());
    return this;
  }
}
