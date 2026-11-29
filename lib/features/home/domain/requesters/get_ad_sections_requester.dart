import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';
import 'package:flutter_tdd/core/http/generic_http/api_names.dart';
import 'package:flutter_tdd/core/http/generic_http/generic_http.dart';
import 'package:flutter_tdd/core/http/models/http_request_model.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/home/data/models/ad_section_model/ad_section_model.dart';
import 'package:flutter_tdd/features/home/domain/repositories/home_repository.dart';
import 'package:flutter_tdd/features/profile/data/models/ad-model/ad_model.dart';

/// The home banner layout. One request for every slot and its banners, so the
/// strip, the carousel and the bottom row never arrive out of step with each
/// other.
class GetAdSectionsRequester extends Requester<List<AdSectionModel>> {
  @override
  Future<void> request({bool fromRemote = true}) async {
    final lang = getIt<GlobalContext>()
        .context()
        .read<DeviceCubit>()
        .state
        .model
        .locale
        .languageCode;

    final model = HttpRequestModel(
      url: ApiNames.listAdSections(lang),
      requestMethod: RequestMethod.get,
      responseType: ResType.list,
      responseKey: (data) => data["data"],
      refresh: fromRemote,
      showLoader: false,
      // The banner block simply collapses when this fails; no reason to put
      // an error in front of someone opening the home screen.
      silentErrors: true,
      toJsonFunc: (json) =>
          List<AdSectionModel>.from(json.map((x) => AdSectionModel.fromJson(x))),
    );

    final result = await GenericHttpImpl<List<AdSectionModel>>()(model);
    await result.when(
      isSuccess: (data) async {
        final sections = data ?? [];
        if (sections.isEmpty) {
          await _fallbackToPlainAds(fromRemote: fromRemote);
          return;
        }
        successState(sections);
      },
      // A server that predates this endpoint answers 404. Rather than let the
      // whole banner block vanish, fall back to the plain ads list the app
      // used before slots existed.
      isError: (_) => _fallbackToPlainAds(fromRemote: fromRemote),
    );
  }

  /// Builds the slots from `NewListAds` by grouping the banners on their own
  /// `type`, in the same order the dashboard seeds them: strip, carousel,
  /// then the wide row.
  Future<void> _fallbackToPlainAds({required bool fromRemote}) async {
    final result = await getIt<HomeRepository>().getAds(fromRemote);
    result.when(
      isSuccess: (ads) {
        final all = ads ?? const <AdModel>[];
        const order = [
          AdPlacements.department,
          AdPlacements.main,
          AdPlacements.secondary,
        ];
        final sections = <AdSectionModel>[];
        for (var i = 0; i < order.length; i++) {
          final slot = all.where((ad) => ad.type == order[i]).toList();
          if (slot.isEmpty) continue;
          sections.add(AdSectionModel(type: order[i], sortOrder: i, ads: slot));
        }
        successState(sections);
      },
      isError: (error) => failedState(error, () => request(fromRemote: fromRemote)),
    );
  }

  void setLoadingState() => loadingState();
}
