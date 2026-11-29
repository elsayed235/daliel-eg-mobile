// ignore_for_file: use_build_context_synchronously

part of 'more_imports.dart';

enum MoreTabs {
  myPlaces,
  fav,
  changePassword,
  myRealEstate,
  settings,
  subscriptions,
  faq,
  contact,
  logout,
  editProfile,
  deleteAccount,
  jobs,
  userJob,
  marketplace,
  myProducts
}

class MoreController {
  final ObsValue<MoreTabs> moreTabsObs = ObsValue.withInit(MoreTabs.myPlaces);

  void getMoreItemRoot(BuildContext context, MoreTabs tab) {
    switch (tab) {
      case MoreTabs.myPlaces:
        AutoRouter.of(context).push(const MyPlacesRoute());
        break;
      case MoreTabs.fav:
        AutoRouter.of(context).push(const FavPlacesRoute());
        break;
      case MoreTabs.changePassword:
        AutoRouter.of(context).push(const ChangePassRoute());
        break;
      case MoreTabs.settings:
        AutoRouter.of(context).push(const SettingsRoute());
        break;
      case MoreTabs.faq:
        AutoRouter.of(context).push(const FAQRoute());
        break;
      case MoreTabs.contact:
        AutoRouter.of(context).push(const ContactUsRoute());
        break;
      case MoreTabs.logout:
        confirmLogout(context);
        break;
      case MoreTabs.editProfile:
        AutoRouter.of(context).push(const EditProfileRoute());
        break;
      // The jobs cases used to be nested inside this one, so tapping
      // "subscriptions" pushed three screens on top of each other.
      case MoreTabs.subscriptions:
        AutoRouter.of(context).push(const SubscriptionsRouter());
        break;
      case MoreTabs.jobs:
        AutoRouter.of(context).push(JobPageRoute(isUserJob: false));
        break;
      case MoreTabs.userJob:
        AutoRouter.of(context).push(const UserJobsPageRoute());
        break;
      case MoreTabs.marketplace:
        AutoRouter.of(context).push(const MarketplaceRoute());
        break;
      case MoreTabs.myProducts:
        AutoRouter.of(context).push(const MyProductsRoute());
        break;
      case MoreTabs.deleteAccount:
        confirmDeleteAccount(context);
        break;
      case MoreTabs.myRealEstate:
        AutoRouter.of(context).push(const MyRealEStateRouter());
        break;
    }
  }

  void confirmLogout(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (context) {
        return ConfirmDialog(
          icon: AppIcons.logout,
          danger: true,
          confirmText: Translate.of(context).areYouSure,
          confirmLabel: Translate.of(context).logout,
          cancelLabel: Translate.of(context).cancel,
          onPressed: () => logout(context),
        );
      },
    );
  }
  void confirmDeleteAccount(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (dialogContext) {
        return ConfirmDialog(
          icon: AppIcons.trash,
          danger: true,
          confirmText: Translate.of(context).deleteAccountDesc,
          confirmLabel: Translate.of(context).deleteAccount,
          cancelLabel: Translate.of(context).cancel,
          onPressed: () {
            Navigator.of(dialogContext).pop();
            deleteAccount(context);
          },
        );
      },
    );
  }

  /// Really deletes the account. This used to call [logout], so the dialog
  /// said the account was deleted while it was only signed out.
  void deleteAccount(BuildContext context) async {
    final params = await _logoutParams(context);
    if (!context.mounted) return;
    final data = await getIt.get<ProfileRepository>().deleteAccount(params);
    if (!context.mounted) return;
    data.when(
      isSuccess: (_) => removeUser(context),
      isError: (error) => AppSnackBar.showSimpleToast(
        msg: error.message,
        type: ToastType.error,
      ),
    );
  }

  void logout(BuildContext context) async {
    var params = await _logoutParams(context);
    var data = await getIt.get<ProfileRepository>().logout(params);
    data.when(
      isSuccess: (data) {
        removeUser(context);
      },
      isError: (error) {
        AppSnackBar.showSimpleToast(
          msg: error.message,
          type: ToastType.error,
        );
      },
    );
  }

  Future<LogoutParams> _logoutParams(BuildContext context) async {
    return LogoutParams(
      deviceId: await getIt.get<GetDeviceId>().deviceId,
      lang: context.read<DeviceCubit>().state.model.locale.languageCode,
    );
  }

  void removeUser(BuildContext context) {
    GlobalState.instance.set("token", null);
    SharedPrefServices().clearUserData();
    context.read<UserCubit>().onUpdateUserData(null);
    context.read<DeviceCubit>().updateUserAuth(false);
    AutoRouter.of(context).replace(const SplashRoute());
  }
}
