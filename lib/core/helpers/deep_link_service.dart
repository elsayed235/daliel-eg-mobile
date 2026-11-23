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
import 'package:uni_links2/uni_links.dart';

class DeepLinkService {
  DeepLinkService._();

  static bool initialLinkHandledBefore = false;

  static final DeepLinkService instance = DeepLinkService._();

  String? _linkToHandle;

  Future<void> initUniLinks() async {
    try {
      _listenToLink();
      _handleInitialLink();
    } on PlatformException catch (e) {
      log(e.message.toString());
    }
  }

  void _listenToLink() {
    uriLinkStream.listen((Uri? uri) {
      // Parse the link and warn the user, if it is not correct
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
    final initialLink = await getInitialLink();
    initialLinkHandledBefore = true;
    if (initialLink != null) {
      _handleReceivedLink(Uri.parse(initialLink));
    }
  }

  Future<void> _handleReceivedLink(Uri? uri) async {
    var id = uri?.queryParameters['id'];
    if (id != null) {
      var context = GetIt.I<GlobalContext>().context();
      GetIt.I<LoadingHelper>().showLoadingDialog();
      var requester = GetPlaceByIdRequester(GetPlaceByIdParams(id: int.parse(id)));
      await requester.request();
      GetIt.I<LoadingHelper>().dismissDialog();
      AutoRouter.of(context).push(PlaceDetailsRoute(id: requester.data!.id!, isMyPlace: false));
    }
  }

}
