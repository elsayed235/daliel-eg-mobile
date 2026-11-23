import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import '../../../helpers/di.dart';
import '../../generic_http/api_names.dart';
import '../../models/request_body_model.dart';
import '../utils/cache_manager.dart';
import '../utils/dio_header.dart';

/// Shared, lazily-created Dio client.
///
/// Previously a brand-new [Dio] (plus a new cache manager that opens the
/// SQLite cache DB) was created for *every* request, which made every call
/// noticeably slower and leaked resources. Now one client is reused, and
/// headers (auth token) are resolved per request by an interceptor so token
/// changes after login/logout are still picked up.
abstract class DioHelper {
  static Dio? _dio;

  static Dio get _shared => _dio ??= _create();

  static Dio _create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiNames.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 25),
        sendTimeout: const Duration(seconds: 60),
      ),
    );
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.headers.addAll(getIt<DioHeader>().call());
          handler.next(options);
        },
      ),
    );
    dio.interceptors.add(CacheManager()().interceptor);
    if (kDebugMode) {
      dio.interceptors.add(
        LogInterceptor(
          responseBody: true,
          requestBody: true,
          logPrint: (data) => log(data.toString()),
        ),
      );
    }
    return dio;
  }

  Dio get dio => _shared;

  Future<MyResult<Response>> call(RequestBodyModel params);
}
