import 'dart:async';
import 'dart:developer';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/services.dart' show PlatformException;
import 'package:flutter/services.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';
import 'package:flutter_tdd/core/helpers/loading_helper.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/features/places/domain/entities/get_place_by_id.dart';
import 'package:flutter_tdd/features/places/domain/requesters/get_place_by_id_requester.dart';
import 'package:get_it/get_it.dart';
import 'package:app_links/app_links.dart';

class DeepLinkService {
  DeepLinkService._();

  static bool initialLinkHandledBefore = false;

  static final DeepLinkService instance = DeepLinkService._();

  String? _linkToHandle;

  final AppLinks _appLinks = AppLinks();
  StreamSubscription<Uri>? _linkSubscription;
  Uri? _initialUri;
  bool _initialSkippedInStream = false;

  Future<void> initUniLinks() async {
    try {
      _listenToLink();
      _handleInitialLink();
    } on PlatformException catch (e) {
      log(e.message.toString());
    }
  }

  void _listenToLink() {
    // initUniLinks runs on every home init; subscribe only once.
    if (_linkSubscription != null) return;
    _linkSubscription = _appLinks.uriLinkStream.listen((Uri uri) {
      // app_links also emits the launch link on this stream; that one is
      // already handled by _handleInitialLink, so skip it once.
      if (!_initialSkippedInStream && _initialUri != null && uri == _initialUri) {
        _initialSkippedInStream = true;
        return;
      }
      _handleReceivedLink(uri);
    }, onError: (err) {
      // Handle exception by warning the user their action did not succeed
      log(err.toString());
    });
  }

  Future<void> _handleInitialLink() async {
    if (initialLinkHandledBefore) {
      if (_linkToHandle != null) {
        _handleReceivedLink(Uri.parse(_linkToHandle!));
        _linkToHandle = null;
      }
      return;
    }
    final initialLink = await _appLinks.getInitialLink();
    initialLinkHandledBefore = true;
    _initialUri = initialLink;
    if (initialLink != null) {
      _handleReceivedLink(initialLink);
    }
  }

  Future<void> _handleReceivedLink(Uri? uri) async {
    // The details screen loads (and shows skeleton / error states for) the
    // place itself. Pre-fetching here crashed on `requester.data!` whenever
    // the request failed or the id was not a number.
    final id = int.tryParse(uri?.queryParameters['id'] ?? '');
    if (id == null) return;
    final context = GetIt.I<GlobalContext>().maybeContext();
    if (context == null || !context.mounted) {
      _linkToHandle = uri.toString();
      return;
    }
    AutoRouter.of(context).push(PlaceDetailsRoute(id: id, isMyPlace: false));
  }

}
