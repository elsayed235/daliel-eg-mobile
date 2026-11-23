import 'package:tf_dio_cache/tf_dio_cache.dart';
import '../../generic_http/api_names.dart';

class CacheManager {
  /// Single instance: opening the cache store is expensive, so it must not be
  /// recreated per request.
  static DioCacheManager? _instance;

  DioCacheManager call() {
    return _instance ??= DioCacheManager(
      CacheConfig(
        baseUrl: ApiNames.baseUrl,
        defaultRequestMethod: "POST",
      ),
    );
  }
}
