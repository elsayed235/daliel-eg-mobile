// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i43;
import 'package:flutter/cupertino.dart' as _i49;
import 'package:flutter/material.dart' as _i45;
import 'package:flutter/rendering.dart' as _i53;
import 'package:flutter_tdd/features/auth/presentation/pages/active_account/active_account_imports.dart'
    as _i1;
import 'package:flutter_tdd/features/auth/presentation/pages/change_pass/change_pass_imports.dart'
    as _i10;
import 'package:flutter_tdd/features/auth/presentation/pages/forget_password/forget_password_imports.dart'
    as _i18;
import 'package:flutter_tdd/features/auth/presentation/pages/login/login_imports.dart'
    as _i23;
import 'package:flutter_tdd/features/auth/presentation/pages/reset_password/reset_password_imports.dart'
    as _i35;
import 'package:flutter_tdd/features/auth/presentation/pages/splash/splash_imports.dart'
    as _i37;
import 'package:flutter_tdd/features/general/presentation/pages/image_zoom/ImageZoom.dart'
    as _i20;
import 'package:flutter_tdd/features/general/presentation/pages/location_address/LocationAddressImports.dart'
    as _i22;
import 'package:flutter_tdd/features/general/presentation/pages/terms/terms_imports.dart'
    as _i41;
import 'package:flutter_tdd/features/home/data/models/cat_model/cat_model.dart'
    as _i47;
import 'package:flutter_tdd/features/home/data/models/offer_model/offer_model.dart'
    as _i44;
import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart'
    as _i50;
import 'package:flutter_tdd/features/home/presentation/pages/all_cats/all_cats_imports.dart'
    as _i7;
import 'package:flutter_tdd/features/home/presentation/pages/filter/filter_imports.dart'
    as _i17;
import 'package:flutter_tdd/features/home/presentation/pages/home/home_imports.dart'
    as _i19;
import 'package:flutter_tdd/features/home/presentation/pages/home/tabs/main_screen/main_screen_imports.dart'
    as _i48;
import 'package:flutter_tdd/features/home/presentation/pages/sub_cats/sub_cats_imports.dart'
    as _i38;
import 'package:flutter_tdd/features/jobs/data/models/job_model/job_model.dart'
    as _i46;
import 'package:flutter_tdd/features/jobs/presentation/pages/add_job/add_and_edit_job_imports.dart'
    as _i2;
import 'package:flutter_tdd/features/jobs/presentation/pages/job_page/job_page_imports.dart'
    as _i21;
import 'package:flutter_tdd/features/jobs/presentation/pages/user_jobs/user_jobs_imports.dart'
    as _i42;
import 'package:flutter_tdd/features/marketplace/data/models/product_details_model/product_details_model.dart'
    as _i51;
import 'package:flutter_tdd/features/marketplace/presentation/pages/add_product/add_product.dart'
    as _i5;
import 'package:flutter_tdd/features/marketplace/presentation/pages/marketplace/marketplace.dart'
    as _i25;
import 'package:flutter_tdd/features/marketplace/presentation/pages/my_products/my_products.dart'
    as _i28;
import 'package:flutter_tdd/features/marketplace/presentation/pages/product_details/product_details.dart'
    as _i24;
import 'package:flutter_tdd/features/notifications/presentation/pages/notifications/notifications_imports.dart'
    as _i30;
import 'package:flutter_tdd/features/places/presenation/pages/add_offer/add_offer_imports.dart'
    as _i3;
import 'package:flutter_tdd/features/places/presenation/pages/add_place/add_place_imports.dart'
    as _i4;
import 'package:flutter_tdd/features/places/presenation/pages/all_places/all_places_imports.dart'
    as _i8;
import 'package:flutter_tdd/features/places/presenation/pages/cats_places/cats_places_imports.dart'
    as _i9;
import 'package:flutter_tdd/features/places/presenation/pages/edit_place/edit_place_imports.dart'
    as _i12;
import 'package:flutter_tdd/features/places/presenation/pages/fav_places/fav_profile_imports.dart'
    as _i16;
import 'package:flutter_tdd/features/places/presenation/pages/my_places/my_places_imports.dart'
    as _i27;
import 'package:flutter_tdd/features/places/presenation/pages/places_details/place_details_imports.dart'
    as _i31;
import 'package:flutter_tdd/features/places/presenation/pages/success_add_place/success_add_place_imports.dart'
    as _i40;
import 'package:flutter_tdd/features/profile/presentation/pages/contact_us/contact_us_imports.dart'
    as _i11;
import 'package:flutter_tdd/features/profile/presentation/pages/edit_profile/edit_profile_imports.dart'
    as _i13;
import 'package:flutter_tdd/features/profile/presentation/pages/fac/fac_imports.dart'
    as _i15;
import 'package:flutter_tdd/features/profile/presentation/pages/more/more_imports.dart'
    as _i26;
import 'package:flutter_tdd/features/profile/presentation/pages/profile/profile_imports.dart'
    as _i32;
import 'package:flutter_tdd/features/profile/presentation/pages/settings/settings_imports.dart'
    as _i36;
import 'package:flutter_tdd/features/profile/presentation/pages/subscriptions/subscriptions_imports.dart'
    as _i39;
import 'package:flutter_tdd/features/real_states/data/models/real_state_model/real_state_model.dart'
    as _i52;
import 'package:flutter_tdd/features/real_states/presentation/pages/add_real_state/add_real_state_imports.dart'
    as _i6;
import 'package:flutter_tdd/features/real_states/presentation/pages/edit_real_state/edit_real_state_imports.dart'
    as _i14;
import 'package:flutter_tdd/features/real_states/presentation/pages/my_real_estates/my_real_estates_imports.dart'
    as _i29;
import 'package:flutter_tdd/features/real_states/presentation/pages/real_e_state_details/real_e_state_details_imports.dart'
    as _i33;
import 'package:flutter_tdd/features/real_states/presentation/pages/real_states/real_states_imports.dart'
    as _i34;

abstract class $AppRouter extends _i43.RootStackRouter {
  $AppRouter({super.navigatorKey});

  @override
  final Map<String, _i43.PageFactory> pagesMap = {
    ActiveAccount.name: (routeData) {
      final args = routeData.argsAs<ActiveAccountArgs>();
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i1.ActiveAccount(
          key: args.key,
          userId: args.userId,
        ),
      );
    },
    AddAndEditJobPageRoute.name: (routeData) {
      final args = routeData.argsAs<AddAndEditJobPageRouteArgs>();
      return _i43.AutoRoutePage<bool>(
        routeData: routeData,
        child: _i2.AddAndEditJob(
          key: args.key,
          model: args.model,
          toUpDate: args.toUpDate,
        ),
      );
    },
    AddOfferRoute.name: (routeData) {
      final args = routeData.argsAs<AddOfferRouteArgs>();
      return _i43.AutoRoutePage<_i44.OfferModel>(
        routeData: routeData,
        child: _i3.AddOffer(
          key: args.key,
          id: args.id,
        ),
      );
    },
    AddPlace.name: (routeData) {
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i4.AddPlace(),
      );
    },
    AddProductRoute.name: (routeData) {
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i5.AddProduct(),
      );
    },
    AddRealStateRoute.name: (routeData) {
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i6.AddRealState(),
      );
    },
    AllCatsRoute.name: (routeData) {
      final args = routeData.argsAs<AllCatsRouteArgs>();
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i7.AllCats(
          key: args.key,
          cats: args.cats,
        ),
      );
    },
    AllPlacesRoute.name: (routeData) {
      final args = routeData.argsAs<AllPlacesRouteArgs>();
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i8.AllPLaces(
          key: args.key,
          type: args.type,
        ),
      );
    },
    CatsPlacesRoute.name: (routeData) {
      final args = routeData.argsAs<CatsPlacesRouteArgs>();
      return _i43.AutoRoutePage<bool>(
        routeData: routeData,
        child: _i9.CatsPlaces(
          key: args.key,
          id: args.id,
          name: args.name,
          isSubscribed: args.isSubscribed,
        ),
      );
    },
    ChangePassRoute.name: (routeData) {
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i10.ChangePass(),
      );
    },
    ContactUsRoute.name: (routeData) {
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i11.ContactUs(),
      );
    },
    EditPlaceRoute.name: (routeData) {
      final args = routeData.argsAs<EditPlaceRouteArgs>();
      return _i43.AutoRoutePage<bool>(
        routeData: routeData,
        child: _i12.EditPlace(
          key: args.key,
          place: args.place,
        ),
      );
    },
    EditProductRoute.name: (routeData) {
      final args = routeData.argsAs<EditProductRouteArgs>();
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i5.EditProduct(
          key: args.key,
          item: args.item,
        ),
      );
    },
    EditProfileRoute.name: (routeData) {
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i13.EditProfile(),
      );
    },
    EditRealStateRoute.name: (routeData) {
      final args = routeData.argsAs<EditRealStateRouteArgs>();
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i14.EditRealState(
          key: args.key,
          model: args.model,
        ),
      );
    },
    FAQRoute.name: (routeData) {
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i15.FAQ(),
      );
    },
    FavPlacesRoute.name: (routeData) {
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i16.FavPlaces(),
      );
    },
    FilterRoute.name: (routeData) {
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i17.Filter(),
      );
    },
    ForgetPassword.name: (routeData) {
      final args = routeData.argsAs<ForgetPasswordArgs>(
          orElse: () => const ForgetPasswordArgs());
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i18.ForgetPassword(
          key: args.key,
          onBack: args.onBack,
        ),
      );
    },
    Home.name: (routeData) {
      final args = routeData.argsAs<HomeArgs>();
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i19.Home(
          key: args.key,
          initialIndex: args.initialIndex,
        ),
      );
    },
    ImageZoomRoute.name: (routeData) {
      final args = routeData.argsAs<ImageZoomRouteArgs>();
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i20.ImageZoom(
          key: args.key,
          images: args.images,
          position: args.position,
        ),
      );
    },
    JobPageRoute.name: (routeData) {
      final args = routeData.argsAs<JobPageRouteArgs>();
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i21.JobPage(
          key: args.key,
          isUserJob: args.isUserJob,
        ),
      );
    },
    LocationAddressRoute.name: (routeData) {
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i22.LocationAddress(),
      );
    },
    LoginRoute.name: (routeData) {
      final args = routeData.argsAs<LoginRouteArgs>();
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i23.Login(
          key: args.key,
          controller: args.controller,
        ),
      );
    },
    ProductDetailsRoute.name: (routeData) {
      final pathParams = routeData.inheritedPathParams;
      final args = routeData.argsAs<ProductDetailsRouteArgs>(
          orElse: () =>
              ProductDetailsRouteArgs(id: pathParams.getString('id')));
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i24.MarketProductDetails(
          key: args.key,
          id: args.id,
        ),
      );
    },
    MarketplaceRoute.name: (routeData) {
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i25.Marketplace(),
      );
    },
    MoreRouter.name: (routeData) {
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i26.More(),
      );
    },
    MyPlacesRoute.name: (routeData) {
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i27.MyPlaces(),
      );
    },
    MyProductsRoute.name: (routeData) {
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i28.MyProducts(),
      );
    },
    MyRealEStateRouter.name: (routeData) {
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i29.MyRealEState(),
      );
    },
    NotificationsRoute.name: (routeData) {
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i30.Notifications(),
      );
    },
    PlaceDetailsRoute.name: (routeData) {
      final args = routeData.argsAs<PlaceDetailsRouteArgs>();
      return _i43.AutoRoutePage<bool>(
        routeData: routeData,
        child: _i31.PlaceDetails(
          key: args.key,
          isMyPlace: args.isMyPlace,
          id: args.id,
        ),
      );
    },
    ProfileRoute.name: (routeData) {
      final args = routeData.argsAs<ProfileRouteArgs>(
          orElse: () => const ProfileRouteArgs());
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i32.Profile(
          forLogin: args.forLogin,
          key: args.key,
        ),
      );
    },
    RealEstateDetailsRoute.name: (routeData) {
      final args = routeData.argsAs<RealEstateDetailsRouteArgs>();
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i33.RealEstateDetails(
          key: args.key,
          model: args.model,
        ),
      );
    },
    RealStatesRoute.name: (routeData) {
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i34.RealStates(),
      );
    },
    ResetPassword.name: (routeData) {
      final args = routeData.argsAs<ResetPasswordArgs>();
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i35.ResetPassword(
          key: args.key,
          userId: args.userId,
          code: args.code,
        ),
      );
    },
    SettingsRoute.name: (routeData) {
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i36.Settings(),
      );
    },
    SplashRoute.name: (routeData) {
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i37.Splash(),
      );
    },
    SubCatsRoute.name: (routeData) {
      final args = routeData.argsAs<SubCatsRouteArgs>();
      return _i43.AutoRoutePage<bool>(
        routeData: routeData,
        child: _i38.SubCats(
          key: args.key,
          id: args.id,
          name: args.name,
          isSubscribed: args.isSubscribed,
        ),
      );
    },
    SubscriptionsRouter.name: (routeData) {
      return _i43.AutoRoutePage<bool>(
        routeData: routeData,
        child: const _i39.Subscriptions(),
      );
    },
    SuccessAddPlaceRoute.name: (routeData) {
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i40.SuccessAddPlace(),
      );
    },
    Terms.name: (routeData) {
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i41.Terms(),
      );
    },
    UserJobsPageRoute.name: (routeData) {
      return _i43.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i42.UserJobs(),
      );
    },
  };
}

/// generated route for
/// [_i1.ActiveAccount]
class ActiveAccount extends _i43.PageRouteInfo<ActiveAccountArgs> {
  ActiveAccount({
    _i45.Key? key,
    required String userId,
    List<_i43.PageRouteInfo>? children,
  }) : super(
          ActiveAccount.name,
          args: ActiveAccountArgs(
            key: key,
            userId: userId,
          ),
          initialChildren: children,
        );

  static const String name = 'ActiveAccount';

  static const _i43.PageInfo<ActiveAccountArgs> page =
      _i43.PageInfo<ActiveAccountArgs>(name);
}

class ActiveAccountArgs {
  const ActiveAccountArgs({
    this.key,
    required this.userId,
  });

  final _i45.Key? key;

  final String userId;

  @override
  String toString() {
    return 'ActiveAccountArgs{key: $key, userId: $userId}';
  }
}

/// generated route for
/// [_i2.AddAndEditJob]
class AddAndEditJobPageRoute
    extends _i43.PageRouteInfo<AddAndEditJobPageRouteArgs> {
  AddAndEditJobPageRoute({
    _i45.Key? key,
    _i46.JobModel? model,
    required bool toUpDate,
    List<_i43.PageRouteInfo>? children,
  }) : super(
          AddAndEditJobPageRoute.name,
          args: AddAndEditJobPageRouteArgs(
            key: key,
            model: model,
            toUpDate: toUpDate,
          ),
          initialChildren: children,
        );

  static const String name = 'AddAndEditJobPageRoute';

  static const _i43.PageInfo<AddAndEditJobPageRouteArgs> page =
      _i43.PageInfo<AddAndEditJobPageRouteArgs>(name);
}

class AddAndEditJobPageRouteArgs {
  const AddAndEditJobPageRouteArgs({
    this.key,
    this.model,
    required this.toUpDate,
  });

  final _i45.Key? key;

  final _i46.JobModel? model;

  final bool toUpDate;

  @override
  String toString() {
    return 'AddAndEditJobPageRouteArgs{key: $key, model: $model, toUpDate: $toUpDate}';
  }
}

/// generated route for
/// [_i3.AddOffer]
class AddOfferRoute extends _i43.PageRouteInfo<AddOfferRouteArgs> {
  AddOfferRoute({
    _i45.Key? key,
    required int id,
    List<_i43.PageRouteInfo>? children,
  }) : super(
          AddOfferRoute.name,
          args: AddOfferRouteArgs(
            key: key,
            id: id,
          ),
          initialChildren: children,
        );

  static const String name = 'AddOfferRoute';

  static const _i43.PageInfo<AddOfferRouteArgs> page =
      _i43.PageInfo<AddOfferRouteArgs>(name);
}

class AddOfferRouteArgs {
  const AddOfferRouteArgs({
    this.key,
    required this.id,
  });

  final _i45.Key? key;

  final int id;

  @override
  String toString() {
    return 'AddOfferRouteArgs{key: $key, id: $id}';
  }
}

/// generated route for
/// [_i4.AddPlace]
class AddPlace extends _i43.PageRouteInfo<void> {
  const AddPlace({List<_i43.PageRouteInfo>? children})
      : super(
          AddPlace.name,
          initialChildren: children,
        );

  static const String name = 'AddPlace';

  static const _i43.PageInfo<void> page = _i43.PageInfo<void>(name);
}

/// generated route for
/// [_i5.AddProduct]
class AddProductRoute extends _i43.PageRouteInfo<void> {
  const AddProductRoute({List<_i43.PageRouteInfo>? children})
      : super(
          AddProductRoute.name,
          initialChildren: children,
        );

  static const String name = 'AddProductRoute';

  static const _i43.PageInfo<void> page = _i43.PageInfo<void>(name);
}

/// generated route for
/// [_i6.AddRealState]
class AddRealStateRoute extends _i43.PageRouteInfo<void> {
  const AddRealStateRoute({List<_i43.PageRouteInfo>? children})
      : super(
          AddRealStateRoute.name,
          initialChildren: children,
        );

  static const String name = 'AddRealStateRoute';

  static const _i43.PageInfo<void> page = _i43.PageInfo<void>(name);
}

/// generated route for
/// [_i7.AllCats]
class AllCatsRoute extends _i43.PageRouteInfo<AllCatsRouteArgs> {
  AllCatsRoute({
    _i45.Key? key,
    required List<_i47.CatModel> cats,
    List<_i43.PageRouteInfo>? children,
  }) : super(
          AllCatsRoute.name,
          args: AllCatsRouteArgs(
            key: key,
            cats: cats,
          ),
          initialChildren: children,
        );

  static const String name = 'AllCatsRoute';

  static const _i43.PageInfo<AllCatsRouteArgs> page =
      _i43.PageInfo<AllCatsRouteArgs>(name);
}

class AllCatsRouteArgs {
  const AllCatsRouteArgs({
    this.key,
    required this.cats,
  });

  final _i45.Key? key;

  final List<_i47.CatModel> cats;

  @override
  String toString() {
    return 'AllCatsRouteArgs{key: $key, cats: $cats}';
  }
}

/// generated route for
/// [_i8.AllPLaces]
class AllPlacesRoute extends _i43.PageRouteInfo<AllPlacesRouteArgs> {
  AllPlacesRoute({
    _i45.Key? key,
    required _i48.PlacesViewTypes type,
    List<_i43.PageRouteInfo>? children,
  }) : super(
          AllPlacesRoute.name,
          args: AllPlacesRouteArgs(
            key: key,
            type: type,
          ),
          initialChildren: children,
        );

  static const String name = 'AllPlacesRoute';

  static const _i43.PageInfo<AllPlacesRouteArgs> page =
      _i43.PageInfo<AllPlacesRouteArgs>(name);
}

class AllPlacesRouteArgs {
  const AllPlacesRouteArgs({
    this.key,
    required this.type,
  });

  final _i45.Key? key;

  final _i48.PlacesViewTypes type;

  @override
  String toString() {
    return 'AllPlacesRouteArgs{key: $key, type: $type}';
  }
}

/// generated route for
/// [_i9.CatsPlaces]
class CatsPlacesRoute extends _i43.PageRouteInfo<CatsPlacesRouteArgs> {
  CatsPlacesRoute({
    _i45.Key? key,
    required int id,
    required String name,
    required bool isSubscribed,
    List<_i43.PageRouteInfo>? children,
  }) : super(
          CatsPlacesRoute.name,
          args: CatsPlacesRouteArgs(
            key: key,
            id: id,
            name: name,
            isSubscribed: isSubscribed,
          ),
          initialChildren: children,
        );

  static const String name = 'CatsPlacesRoute';

  static const _i43.PageInfo<CatsPlacesRouteArgs> page =
      _i43.PageInfo<CatsPlacesRouteArgs>(name);
}

class CatsPlacesRouteArgs {
  const CatsPlacesRouteArgs({
    this.key,
    required this.id,
    required this.name,
    required this.isSubscribed,
  });

  final _i45.Key? key;

  final int id;

  final String name;

  final bool isSubscribed;

  @override
  String toString() {
    return 'CatsPlacesRouteArgs{key: $key, id: $id, name: $name, isSubscribed: $isSubscribed}';
  }
}

/// generated route for
/// [_i10.ChangePass]
class ChangePassRoute extends _i43.PageRouteInfo<void> {
  const ChangePassRoute({List<_i43.PageRouteInfo>? children})
      : super(
          ChangePassRoute.name,
          initialChildren: children,
        );

  static const String name = 'ChangePassRoute';

  static const _i43.PageInfo<void> page = _i43.PageInfo<void>(name);
}

/// generated route for
/// [_i11.ContactUs]
class ContactUsRoute extends _i43.PageRouteInfo<void> {
  const ContactUsRoute({List<_i43.PageRouteInfo>? children})
      : super(
          ContactUsRoute.name,
          initialChildren: children,
        );

  static const String name = 'ContactUsRoute';

  static const _i43.PageInfo<void> page = _i43.PageInfo<void>(name);
}

/// generated route for
/// [_i12.EditPlace]
class EditPlaceRoute extends _i43.PageRouteInfo<EditPlaceRouteArgs> {
  EditPlaceRoute({
    _i49.Key? key,
    required _i50.PlaceModel place,
    List<_i43.PageRouteInfo>? children,
  }) : super(
          EditPlaceRoute.name,
          args: EditPlaceRouteArgs(
            key: key,
            place: place,
          ),
          initialChildren: children,
        );

  static const String name = 'EditPlaceRoute';

  static const _i43.PageInfo<EditPlaceRouteArgs> page =
      _i43.PageInfo<EditPlaceRouteArgs>(name);
}

class EditPlaceRouteArgs {
  const EditPlaceRouteArgs({
    this.key,
    required this.place,
  });

  final _i49.Key? key;

  final _i50.PlaceModel place;

  @override
  String toString() {
    return 'EditPlaceRouteArgs{key: $key, place: $place}';
  }
}

/// generated route for
/// [_i5.EditProduct]
class EditProductRoute extends _i43.PageRouteInfo<EditProductRouteArgs> {
  EditProductRoute({
    _i45.Key? key,
    required _i51.ProductDetailsModel item,
    List<_i43.PageRouteInfo>? children,
  }) : super(
          EditProductRoute.name,
          args: EditProductRouteArgs(
            key: key,
            item: item,
          ),
          initialChildren: children,
        );

  static const String name = 'EditProductRoute';

  static const _i43.PageInfo<EditProductRouteArgs> page =
      _i43.PageInfo<EditProductRouteArgs>(name);
}

class EditProductRouteArgs {
  const EditProductRouteArgs({
    this.key,
    required this.item,
  });

  final _i45.Key? key;

  final _i51.ProductDetailsModel item;

  @override
  String toString() {
    return 'EditProductRouteArgs{key: $key, item: $item}';
  }
}

/// generated route for
/// [_i13.EditProfile]
class EditProfileRoute extends _i43.PageRouteInfo<void> {
  const EditProfileRoute({List<_i43.PageRouteInfo>? children})
      : super(
          EditProfileRoute.name,
          initialChildren: children,
        );

  static const String name = 'EditProfileRoute';

  static const _i43.PageInfo<void> page = _i43.PageInfo<void>(name);
}

/// generated route for
/// [_i14.EditRealState]
class EditRealStateRoute extends _i43.PageRouteInfo<EditRealStateRouteArgs> {
  EditRealStateRoute({
    _i45.Key? key,
    required _i52.RealStateModel model,
    List<_i43.PageRouteInfo>? children,
  }) : super(
          EditRealStateRoute.name,
          args: EditRealStateRouteArgs(
            key: key,
            model: model,
          ),
          initialChildren: children,
        );

  static const String name = 'EditRealStateRoute';

  static const _i43.PageInfo<EditRealStateRouteArgs> page =
      _i43.PageInfo<EditRealStateRouteArgs>(name);
}

class EditRealStateRouteArgs {
  const EditRealStateRouteArgs({
    this.key,
    required this.model,
  });

  final _i45.Key? key;

  final _i52.RealStateModel model;

  @override
  String toString() {
    return 'EditRealStateRouteArgs{key: $key, model: $model}';
  }
}

/// generated route for
/// [_i15.FAQ]
class FAQRoute extends _i43.PageRouteInfo<void> {
  const FAQRoute({List<_i43.PageRouteInfo>? children})
      : super(
          FAQRoute.name,
          initialChildren: children,
        );

  static const String name = 'FAQRoute';

  static const _i43.PageInfo<void> page = _i43.PageInfo<void>(name);
}

/// generated route for
/// [_i16.FavPlaces]
class FavPlacesRoute extends _i43.PageRouteInfo<void> {
  const FavPlacesRoute({List<_i43.PageRouteInfo>? children})
      : super(
          FavPlacesRoute.name,
          initialChildren: children,
        );

  static const String name = 'FavPlacesRoute';

  static const _i43.PageInfo<void> page = _i43.PageInfo<void>(name);
}

/// generated route for
/// [_i17.Filter]
class FilterRoute extends _i43.PageRouteInfo<void> {
  const FilterRoute({List<_i43.PageRouteInfo>? children})
      : super(
          FilterRoute.name,
          initialChildren: children,
        );

  static const String name = 'FilterRoute';

  static const _i43.PageInfo<void> page = _i43.PageInfo<void>(name);
}

/// generated route for
/// [_i18.ForgetPassword]
class ForgetPassword extends _i43.PageRouteInfo<ForgetPasswordArgs> {
  ForgetPassword({
    _i45.Key? key,
    void Function()? onBack,
    List<_i43.PageRouteInfo>? children,
  }) : super(
          ForgetPassword.name,
          args: ForgetPasswordArgs(
            key: key,
            onBack: onBack,
          ),
          initialChildren: children,
        );

  static const String name = 'ForgetPassword';

  static const _i43.PageInfo<ForgetPasswordArgs> page =
      _i43.PageInfo<ForgetPasswordArgs>(name);
}

class ForgetPasswordArgs {
  const ForgetPasswordArgs({
    this.key,
    this.onBack,
  });

  final _i45.Key? key;

  final void Function()? onBack;

  @override
  String toString() {
    return 'ForgetPasswordArgs{key: $key, onBack: $onBack}';
  }
}

/// generated route for
/// [_i19.Home]
class Home extends _i43.PageRouteInfo<HomeArgs> {
  Home({
    _i53.Key? key,
    required int initialIndex,
    List<_i43.PageRouteInfo>? children,
  }) : super(
          Home.name,
          args: HomeArgs(
            key: key,
            initialIndex: initialIndex,
          ),
          initialChildren: children,
        );

  static const String name = 'Home';

  static const _i43.PageInfo<HomeArgs> page = _i43.PageInfo<HomeArgs>(name);
}

class HomeArgs {
  const HomeArgs({
    this.key,
    required this.initialIndex,
  });

  final _i53.Key? key;

  final int initialIndex;

  @override
  String toString() {
    return 'HomeArgs{key: $key, initialIndex: $initialIndex}';
  }
}

/// generated route for
/// [_i20.ImageZoom]
class ImageZoomRoute extends _i43.PageRouteInfo<ImageZoomRouteArgs> {
  ImageZoomRoute({
    _i45.Key? key,
    required List<String> images,
    required int position,
    List<_i43.PageRouteInfo>? children,
  }) : super(
          ImageZoomRoute.name,
          args: ImageZoomRouteArgs(
            key: key,
            images: images,
            position: position,
          ),
          initialChildren: children,
        );

  static const String name = 'ImageZoomRoute';

  static const _i43.PageInfo<ImageZoomRouteArgs> page =
      _i43.PageInfo<ImageZoomRouteArgs>(name);
}

class ImageZoomRouteArgs {
  const ImageZoomRouteArgs({
    this.key,
    required this.images,
    required this.position,
  });

  final _i45.Key? key;

  final List<String> images;

  final int position;

  @override
  String toString() {
    return 'ImageZoomRouteArgs{key: $key, images: $images, position: $position}';
  }
}

/// generated route for
/// [_i21.JobPage]
class JobPageRoute extends _i43.PageRouteInfo<JobPageRouteArgs> {
  JobPageRoute({
    _i49.Key? key,
    required bool isUserJob,
    List<_i43.PageRouteInfo>? children,
  }) : super(
          JobPageRoute.name,
          args: JobPageRouteArgs(
            key: key,
            isUserJob: isUserJob,
          ),
          initialChildren: children,
        );

  static const String name = 'JobPageRoute';

  static const _i43.PageInfo<JobPageRouteArgs> page =
      _i43.PageInfo<JobPageRouteArgs>(name);
}

class JobPageRouteArgs {
  const JobPageRouteArgs({
    this.key,
    required this.isUserJob,
  });

  final _i49.Key? key;

  final bool isUserJob;

  @override
  String toString() {
    return 'JobPageRouteArgs{key: $key, isUserJob: $isUserJob}';
  }
}

/// generated route for
/// [_i22.LocationAddress]
class LocationAddressRoute extends _i43.PageRouteInfo<void> {
  const LocationAddressRoute({List<_i43.PageRouteInfo>? children})
      : super(
          LocationAddressRoute.name,
          initialChildren: children,
        );

  static const String name = 'LocationAddressRoute';

  static const _i43.PageInfo<void> page = _i43.PageInfo<void>(name);
}

/// generated route for
/// [_i23.Login]
class LoginRoute extends _i43.PageRouteInfo<LoginRouteArgs> {
  LoginRoute({
    _i45.Key? key,
    required _i32.ProfileController controller,
    List<_i43.PageRouteInfo>? children,
  }) : super(
          LoginRoute.name,
          args: LoginRouteArgs(
            key: key,
            controller: controller,
          ),
          initialChildren: children,
        );

  static const String name = 'LoginRoute';

  static const _i43.PageInfo<LoginRouteArgs> page =
      _i43.PageInfo<LoginRouteArgs>(name);
}

class LoginRouteArgs {
  const LoginRouteArgs({
    this.key,
    required this.controller,
  });

  final _i45.Key? key;

  final _i32.ProfileController controller;

  @override
  String toString() {
    return 'LoginRouteArgs{key: $key, controller: $controller}';
  }
}

/// generated route for
/// [_i24.MarketProductDetails]
class ProductDetailsRoute extends _i43.PageRouteInfo<ProductDetailsRouteArgs> {
  ProductDetailsRoute({
    _i45.Key? key,
    required String id,
    List<_i43.PageRouteInfo>? children,
  }) : super(
          ProductDetailsRoute.name,
          args: ProductDetailsRouteArgs(
            key: key,
            id: id,
          ),
          rawPathParams: {'id': id},
          initialChildren: children,
        );

  static const String name = 'ProductDetailsRoute';

  static const _i43.PageInfo<ProductDetailsRouteArgs> page =
      _i43.PageInfo<ProductDetailsRouteArgs>(name);
}

class ProductDetailsRouteArgs {
  const ProductDetailsRouteArgs({
    this.key,
    required this.id,
  });

  final _i45.Key? key;

  final String id;

  @override
  String toString() {
    return 'ProductDetailsRouteArgs{key: $key, id: $id}';
  }
}

/// generated route for
/// [_i25.Marketplace]
class MarketplaceRoute extends _i43.PageRouteInfo<void> {
  const MarketplaceRoute({List<_i43.PageRouteInfo>? children})
      : super(
          MarketplaceRoute.name,
          initialChildren: children,
        );

  static const String name = 'MarketplaceRoute';

  static const _i43.PageInfo<void> page = _i43.PageInfo<void>(name);
}

/// generated route for
/// [_i26.More]
class MoreRouter extends _i43.PageRouteInfo<void> {
  const MoreRouter({List<_i43.PageRouteInfo>? children})
      : super(
          MoreRouter.name,
          initialChildren: children,
        );

  static const String name = 'MoreRouter';

  static const _i43.PageInfo<void> page = _i43.PageInfo<void>(name);
}

/// generated route for
/// [_i27.MyPlaces]
class MyPlacesRoute extends _i43.PageRouteInfo<void> {
  const MyPlacesRoute({List<_i43.PageRouteInfo>? children})
      : super(
          MyPlacesRoute.name,
          initialChildren: children,
        );

  static const String name = 'MyPlacesRoute';

  static const _i43.PageInfo<void> page = _i43.PageInfo<void>(name);
}

/// generated route for
/// [_i28.MyProducts]
class MyProductsRoute extends _i43.PageRouteInfo<void> {
  const MyProductsRoute({List<_i43.PageRouteInfo>? children})
      : super(
          MyProductsRoute.name,
          initialChildren: children,
        );

  static const String name = 'MyProductsRoute';

  static const _i43.PageInfo<void> page = _i43.PageInfo<void>(name);
}

/// generated route for
/// [_i29.MyRealEState]
class MyRealEStateRouter extends _i43.PageRouteInfo<void> {
  const MyRealEStateRouter({List<_i43.PageRouteInfo>? children})
      : super(
          MyRealEStateRouter.name,
          initialChildren: children,
        );

  static const String name = 'MyRealEStateRouter';

  static const _i43.PageInfo<void> page = _i43.PageInfo<void>(name);
}

/// generated route for
/// [_i30.Notifications]
class NotificationsRoute extends _i43.PageRouteInfo<void> {
  const NotificationsRoute({List<_i43.PageRouteInfo>? children})
      : super(
          NotificationsRoute.name,
          initialChildren: children,
        );

  static const String name = 'NotificationsRoute';

  static const _i43.PageInfo<void> page = _i43.PageInfo<void>(name);
}

/// generated route for
/// [_i31.PlaceDetails]
class PlaceDetailsRoute extends _i43.PageRouteInfo<PlaceDetailsRouteArgs> {
  PlaceDetailsRoute({
    _i49.Key? key,
    required bool isMyPlace,
    required int id,
    List<_i43.PageRouteInfo>? children,
  }) : super(
          PlaceDetailsRoute.name,
          args: PlaceDetailsRouteArgs(
            key: key,
            isMyPlace: isMyPlace,
            id: id,
          ),
          initialChildren: children,
        );

  static const String name = 'PlaceDetailsRoute';

  static const _i43.PageInfo<PlaceDetailsRouteArgs> page =
      _i43.PageInfo<PlaceDetailsRouteArgs>(name);
}

class PlaceDetailsRouteArgs {
  const PlaceDetailsRouteArgs({
    this.key,
    required this.isMyPlace,
    required this.id,
  });

  final _i49.Key? key;

  final bool isMyPlace;

  final int id;

  @override
  String toString() {
    return 'PlaceDetailsRouteArgs{key: $key, isMyPlace: $isMyPlace, id: $id}';
  }
}

/// generated route for
/// [_i32.Profile]
class ProfileRoute extends _i43.PageRouteInfo<ProfileRouteArgs> {
  ProfileRoute({
    bool? forLogin,
    _i49.Key? key,
    List<_i43.PageRouteInfo>? children,
  }) : super(
          ProfileRoute.name,
          args: ProfileRouteArgs(
            forLogin: forLogin,
            key: key,
          ),
          initialChildren: children,
        );

  static const String name = 'ProfileRoute';

  static const _i43.PageInfo<ProfileRouteArgs> page =
      _i43.PageInfo<ProfileRouteArgs>(name);
}

class ProfileRouteArgs {
  const ProfileRouteArgs({
    this.forLogin,
    this.key,
  });

  final bool? forLogin;

  final _i49.Key? key;

  @override
  String toString() {
    return 'ProfileRouteArgs{forLogin: $forLogin, key: $key}';
  }
}

/// generated route for
/// [_i33.RealEstateDetails]
class RealEstateDetailsRoute
    extends _i43.PageRouteInfo<RealEstateDetailsRouteArgs> {
  RealEstateDetailsRoute({
    _i45.Key? key,
    required _i52.RealStateModel model,
    List<_i43.PageRouteInfo>? children,
  }) : super(
          RealEstateDetailsRoute.name,
          args: RealEstateDetailsRouteArgs(
            key: key,
            model: model,
          ),
          initialChildren: children,
        );

  static const String name = 'RealEstateDetailsRoute';

  static const _i43.PageInfo<RealEstateDetailsRouteArgs> page =
      _i43.PageInfo<RealEstateDetailsRouteArgs>(name);
}

class RealEstateDetailsRouteArgs {
  const RealEstateDetailsRouteArgs({
    this.key,
    required this.model,
  });

  final _i45.Key? key;

  final _i52.RealStateModel model;

  @override
  String toString() {
    return 'RealEstateDetailsRouteArgs{key: $key, model: $model}';
  }
}

/// generated route for
/// [_i34.RealStates]
class RealStatesRoute extends _i43.PageRouteInfo<void> {
  const RealStatesRoute({List<_i43.PageRouteInfo>? children})
      : super(
          RealStatesRoute.name,
          initialChildren: children,
        );

  static const String name = 'RealStatesRoute';

  static const _i43.PageInfo<void> page = _i43.PageInfo<void>(name);
}

/// generated route for
/// [_i35.ResetPassword]
class ResetPassword extends _i43.PageRouteInfo<ResetPasswordArgs> {
  ResetPassword({
    _i45.Key? key,
    required String userId,
    required String code,
    List<_i43.PageRouteInfo>? children,
  }) : super(
          ResetPassword.name,
          args: ResetPasswordArgs(
            key: key,
            userId: userId,
            code: code,
          ),
          initialChildren: children,
        );

  static const String name = 'ResetPassword';

  static const _i43.PageInfo<ResetPasswordArgs> page =
      _i43.PageInfo<ResetPasswordArgs>(name);
}

class ResetPasswordArgs {
  const ResetPasswordArgs({
    this.key,
    required this.userId,
    required this.code,
  });

  final _i45.Key? key;

  final String userId;

  final String code;

  @override
  String toString() {
    return 'ResetPasswordArgs{key: $key, userId: $userId, code: $code}';
  }
}

/// generated route for
/// [_i36.Settings]
class SettingsRoute extends _i43.PageRouteInfo<void> {
  const SettingsRoute({List<_i43.PageRouteInfo>? children})
      : super(
          SettingsRoute.name,
          initialChildren: children,
        );

  static const String name = 'SettingsRoute';

  static const _i43.PageInfo<void> page = _i43.PageInfo<void>(name);
}

/// generated route for
/// [_i37.Splash]
class SplashRoute extends _i43.PageRouteInfo<void> {
  const SplashRoute({List<_i43.PageRouteInfo>? children})
      : super(
          SplashRoute.name,
          initialChildren: children,
        );

  static const String name = 'SplashRoute';

  static const _i43.PageInfo<void> page = _i43.PageInfo<void>(name);
}

/// generated route for
/// [_i38.SubCats]
class SubCatsRoute extends _i43.PageRouteInfo<SubCatsRouteArgs> {
  SubCatsRoute({
    _i45.Key? key,
    required int id,
    required String name,
    required bool isSubscribed,
    List<_i43.PageRouteInfo>? children,
  }) : super(
          SubCatsRoute.name,
          args: SubCatsRouteArgs(
            key: key,
            id: id,
            name: name,
            isSubscribed: isSubscribed,
          ),
          initialChildren: children,
        );

  static const String name = 'SubCatsRoute';

  static const _i43.PageInfo<SubCatsRouteArgs> page =
      _i43.PageInfo<SubCatsRouteArgs>(name);
}

class SubCatsRouteArgs {
  const SubCatsRouteArgs({
    this.key,
    required this.id,
    required this.name,
    required this.isSubscribed,
  });

  final _i45.Key? key;

  final int id;

  final String name;

  final bool isSubscribed;

  @override
  String toString() {
    return 'SubCatsRouteArgs{key: $key, id: $id, name: $name, isSubscribed: $isSubscribed}';
  }
}

/// generated route for
/// [_i39.Subscriptions]
class SubscriptionsRouter extends _i43.PageRouteInfo<void> {
  const SubscriptionsRouter({List<_i43.PageRouteInfo>? children})
      : super(
          SubscriptionsRouter.name,
          initialChildren: children,
        );

  static const String name = 'SubscriptionsRouter';

  static const _i43.PageInfo<void> page = _i43.PageInfo<void>(name);
}

/// generated route for
/// [_i40.SuccessAddPlace]
class SuccessAddPlaceRoute extends _i43.PageRouteInfo<void> {
  const SuccessAddPlaceRoute({List<_i43.PageRouteInfo>? children})
      : super(
          SuccessAddPlaceRoute.name,
          initialChildren: children,
        );

  static const String name = 'SuccessAddPlaceRoute';

  static const _i43.PageInfo<void> page = _i43.PageInfo<void>(name);
}

/// generated route for
/// [_i41.Terms]
class Terms extends _i43.PageRouteInfo<void> {
  const Terms({List<_i43.PageRouteInfo>? children})
      : super(
          Terms.name,
          initialChildren: children,
        );

  static const String name = 'Terms';

  static const _i43.PageInfo<void> page = _i43.PageInfo<void>(name);
}

/// generated route for
/// [_i42.UserJobs]
class UserJobsPageRoute extends _i43.PageRouteInfo<void> {
  const UserJobsPageRoute({List<_i43.PageRouteInfo>? children})
      : super(
          UserJobsPageRoute.name,
          initialChildren: children,
        );

  static const String name = 'UserJobsPageRoute';

  static const _i43.PageInfo<void> page = _i43.PageInfo<void>(name);
}
