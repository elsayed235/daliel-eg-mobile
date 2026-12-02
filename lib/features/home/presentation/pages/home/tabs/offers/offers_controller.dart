part of 'offers_imports.dart';

class OffersController {
  final GetOffersRequester _offersRequester = GetOffersRequester();

  OffersController() {
    _init();
  }

  /// Cache first, then network – sequential so a slow cache read can't
  /// overwrite fresh data (they used to run in parallel).
  Future<void> _init() async {
    _offersRequester.setLoadingState();
    await _offersRequester.request(fromRemote: false);
    await _offersRequester.request();
  }

  /// Language changed: drop the old-language offers and reload.
  Future<void> reloadForLanguage() async {
    _offersRequester.setLoadingState();
    await _offersRequester.request();
  }

  /// Pull-to-refresh: keeps current offers on screen (no skeleton flash) and
  /// completes when the network call finishes.
  Future<void> getOffers() => _offersRequester.request();
}
