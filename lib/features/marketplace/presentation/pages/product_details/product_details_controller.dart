import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/features/auth/presentation/manager/user_cubit/user_cubit.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_details_model/product_details_model.dart';
import 'package:flutter_tdd/features/marketplace/domain/repository/marketplace_repository.dart';
import 'package:flutter_tdd/features/marketplace/domain/requesters/get_product_requester.dart';

class ProductDetailsController {
  final String id;
  late final GetProductRequester requester;

  /// Which photo the swiper is on, for the dots.
  final ObsValue<int> pageObs = ObsValue.withInit(0);

  /// Drives the collapsing header: true once the photo has scrolled away, so
  /// the round buttons go flat and the title fades in — same behaviour as a
  /// place page.
  final ObsValue<bool> collapsedObs = ObsValue.withInit(false);
  final ScrollController scrollController = ScrollController();

  /// Set once the listing was changed here, so the list that opened this page
  /// knows it has to reload.
  bool changed = false;

  ProductDetailsController(this.id) {
    requester = GetProductRequester(id);
    requester.setLoadingState();
    requester.request();
    scrollController.addListener(_onScroll);
  }

  /// [collapsedThreshold] is the expanded header height minus the pinned bar.
  static const double collapsedThreshold = 300;

  void _onScroll() {
    final collapsed = scrollController.offset > collapsedThreshold;
    if (collapsed == collapsedObs.getValue()) return;
    collapsedObs.setValue(collapsed);
    collapsedObs.refresh();
  }

  void dispose() {
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
  }

  ProductDetailsModel? get item => requester.data;

  /// The owner gets edit / delete; everyone else gets call + WhatsApp.
  bool isMine(BuildContext context) {
    final userId = context.read<UserCubit>().state.model?.id ?? "";
    final owner = item?.product.userId ?? "";
    return userId.isNotEmpty && userId == owner;
  }

  Future<bool> removeProduct(BuildContext context) async {
    final result = await getIt<MarketplaceRepository>().removeProduct(id);
    if (!context.mounted) {
      return result.when(isSuccess: (_) => true, isError: (_) => false);
    }
    return result.when(
      isSuccess: (_) {
        changed = true;
        AppSnackBar.showSimpleToast(
          msg: Translate.of(context).deletedSuccessfully,
          type: ToastType.success,
        );
        return true;
      },
      isError: (error) {
        AppSnackBar.showSimpleToast(msg: error.message);
        return false;
      },
    );
  }
}
