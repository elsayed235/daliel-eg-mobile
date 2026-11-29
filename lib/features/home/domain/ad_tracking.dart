import 'package:flutter_tdd/core/http/generic_http/api_names.dart';
import 'package:flutter_tdd/core/http/generic_http/generic_http.dart';
import 'package:flutter_tdd/core/http/models/http_request_model.dart';

/// Counts banner views and taps on the server.
///
/// Fire-and-forget by design: a tracking call must never delay a banner
/// rendering or block a tap from opening, and a failure is never surfaced to
/// the user. Without these the advertiser has no evidence their banner was
/// ever seen, which is what makes an ad slot sellable.
class AdTracking {
  AdTracking._();

  /// Ids already counted this session, so a carousel looping past the same
  /// banner every few seconds does not inflate the numbers.
  static final Set<int> _seen = <int>{};

  static void impression(int adId) {
    if (!_seen.add(adId)) return;
    _send(ApiNames.adImpression, adId);
  }

  static void click(int adId) => _send(ApiNames.adClick, adId);

  static void _send(String url, int adId) {
    final model = HttpRequestModel(
      url: url,
      requestMethod: RequestMethod.post,
      responseType: ResType.type,
      requestBody: {"adId": adId},
      isFormData: true,
      showLoader: false,
      silentErrors: true,
    );
    // Deliberately not awaited, and errors are swallowed.
    GenericHttpImpl<bool>().call(model).catchError((_) => null);
  }
}
