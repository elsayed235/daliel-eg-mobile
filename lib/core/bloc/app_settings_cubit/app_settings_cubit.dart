import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/features/profile/data/models/settings_model/settings_model.dart';
import 'package:flutter_tdd/features/profile/domain/repository/profile_repository.dart';

/// The dashboard's app-control settings, fetched once at launch: the minimum
/// version, maintenance mode and the per-feature kill switches.
///
/// State is null until the first fetch succeeds. Everything that reads it
/// treats null as "allow", so a slow or failed settings call never hides a
/// working feature — the switches only ever turn things *off* deliberately.
class AppSettingsCubit extends Cubit<SettingsModel?> {
  AppSettingsCubit() : super(null);

  Future<void> load() async {
    final result = await getIt<ProfileRepository>().getSettings();
    result.when(
      isSuccess: (data) {
        if (data != null) emit(data);
      },
      // Silent: this runs in the background on launch and the app works
      // without it.
      isError: (_) {},
    );
  }

  bool get marketplaceEnabled => state?.marketplaceEnabled ?? true;

  bool get chatEnabled => state?.chatEnabled ?? true;

  bool get walletEnabled => state?.walletEnabled ?? true;

  bool get maintenanceMode => state?.maintenanceMode ?? false;

  String? get maintenanceMessage => state?.maintenanceMessage;
}
