import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/core/requester/requester.dart';
import 'package:flutter_tdd/features/home/data/data_sources/home_remote_data_source.dart';
import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
import 'package:flutter_tdd/features/home/domain/entities/get_latest_places_params.dart';
import 'package:flutter_tdd/features/home/domain/entities/get_near_by_places_params.dart';
import 'package:flutter_tdd/features/home/domain/entities/get_special_places_params.dart';
import 'package:flutter_tdd/features/home/domain/entities/search_params.dart';

class FilterRequester extends Requester<List<PlaceModel>> {
  late SearchParams params;

  /// Incremented per request so a slow, older response can't overwrite the
  /// results of a newer query while the user is typing.
  int _token = 0;

  // The constructor used to fire two searches with an empty query as soon as
  // the screen opened. Searching now starts only when the user types.
  FilterRequester({required this.params});

  @override
  Future<void> request({bool fromRemote = true, SearchParams? params}) async {
    if (params != null) this.params = params;
    final token = ++_token;
    final current = this.params;
    loadingState();
    // The search API returns nothing without text, so filter-only browsing
    // uses a pool of the latest, nearby and featured places instead (the
    // filters are then applied locally).
    final result = current.search.trim().isEmpty
        ? await _browsePool()
        : await getIt<HomeRemoteDataSource>().search(current);
    if (token != _token || isClosed) return;
    result.when(
      isSuccess: (data) => successState(data ?? []),
      // Retry re-runs the same query (it used to fall back to the empty one).
      isError: (error) => failedState(error, () => request(params: current)),
    );
  }

  Future<MyResult<List<PlaceModel>>> _browsePool() async {
    final source = getIt<HomeRemoteDataSource>();
    final results = await Future.wait([
      source.getLatestPlaces(GetLatestPlacesParams(refresh: true)),
      source.getNearbyPlaces(GetNearByPlacesParams(refresh: true)),
      source.getSpecialPlaces(GetSpecialPlacesParams(refresh: true)),
    ]);
    final ok = results.where((r) => r.isSuccess).toList();
    if (ok.isEmpty) return results.first;
    final byId = <int, PlaceModel>{};
    for (final r in ok) {
      for (final p in r.data ?? const <PlaceModel>[]) {
        if (p.id != null) byId.putIfAbsent(p.id!, () => p);
      }
    }
    return MyResult.isSuccess(byId.values.toList());
  }

  /// Cancels any in-flight request result and clears the list.
  void reset() {
    _token++;
    successState(const []);
  }
}
