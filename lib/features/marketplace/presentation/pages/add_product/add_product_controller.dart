import 'dart:io';

// auto_route exports its own CupertinoPageRoute transitions builder.
import 'package:auto_route/auto_route.dart' hide CupertinoPageRoute;
import 'package:flutter/cupertino.dart' show CupertinoPageRoute;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/loading_helper.dart';
import 'package:flutter_tdd/core/helpers/utilities.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/features/general/domain/entities/location_entity.dart';
import 'package:flutter_tdd/features/general/presentation/pages/location_address/LocationAddressImports.dart';
import 'package:flutter_tdd/features/general/presentation/pages/location_address/location_cubit/location_cubit.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_details_model/product_details_model.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_media_model/product_media_model.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_model/product_model.dart';
import 'package:flutter_tdd/features/marketplace/domain/entities/product_params.dart';
import 'package:flutter_tdd/features/marketplace/domain/repository/marketplace_repository.dart';
import 'package:flutter_tdd/features/marketplace/domain/requesters/get_product_cats_requester.dart';

/// Posting and editing a listing share one controller: [editing] is null when
/// posting. Mirrors the add / edit real-estate controllers, including the
/// image picker and the map-based location.
class AddProductController {
  final ProductDetailsModel? editing;

  final GlobalKey<FormState> formKey = GlobalKey();
  final LocationCubit locationCubit = LocationCubit();
  final GetProductCatsRequester catsRequester = GetProductCatsRequester();

  final TextEditingController titleController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController location = TextEditingController();

  /// Photos picked on this device, still to upload.
  final ObsValue<List<File>> imagesObs = ObsValue.withInit([]);

  /// Photos already on the server (edit only); removing one calls the API.
  final ObsValue<List<ProductMediaModel>> existingImagesObs = ObsValue.withInit([]);

  /// Selected department id (a Guid string).
  final ObsValue<String?> catObs = ObsValue.withInit(null);
  final ObsValue<bool> isAuctionObs = ObsValue.withInit(false);

  /// 1 = new, 2 = used. Used is the common case on a classifieds app.
  final ObsValue<int> conditionObs = ObsValue.withInit(ProductConditions.used);
  final ObsValue<bool> isNegotiableObs = ObsValue.withInit(false);
  final ObsValue<bool> hasCommentsObs = ObsValue.withInit(true);

  bool get isEditing => editing != null;

  /// True when editing a listing that already has a main image and the seller
  /// has not picked a new one, so `MainImage` must be left untouched.
  bool get _keepMainImage =>
      isEditing && (editing!.product.mainImage ?? '').trim().isNotEmpty;

  AddProductController({this.editing}) {
    catsRequester.request();
    if (editing != null) _prefill(editing!);
  }

  void _prefill(ProductDetailsModel item) {
    final product = item.product;
    titleController.text = product.name;
    descController.text = product.description ?? "";
    priceController.text = product.price > 0 ? product.price.toString() : "";
    phoneController.text = product.phone ?? "";
    location.text = product.address ?? "";
    catObs.setValue(product.departmentId ?? product.subDepartment ?? product.mainDepartment);
    isAuctionObs.setValue(product.isAuction);
    conditionObs.setValue(product.condition);
    isNegotiableObs.setValue(product.isNegotiable);
    hasCommentsObs.setValue(product.hasComments);
    existingImagesObs.setValue(item.productMedias.where((e) => e.isImage).toList());
    final lat = double.tryParse(product.lat ?? "");
    final lng = double.tryParse(product.lng ?? "");
    if (lat != null && lng != null) {
      locationCubit.onLocationUpdated(
        LocationEntity(lat: lat, lng: lng, address: product.address ?? ""),
      );
    }
  }

  /// `MainImage` counts as one of the photos the seller already uploaded.
  int get totalImages =>
      imagesObs.getValue().length +
      existingImagesObs.getValue().length +
      (_keepMainImage ? 1 : 0);

  Future<void> addImages() async {
    final picked = await getIt<Utilities>().getImages();
    if (picked.isEmpty) return;
    final value = List.of(imagesObs.getValue())..addAll(picked);
    imagesObs.setValue(value);
    imagesObs.refresh();
  }

  void removeNewImage(int index) {
    final value = List.of(imagesObs.getValue())..removeAt(index);
    imagesObs.setValue(value);
    imagesObs.refresh();
  }

  Future<void> removeExistingImage(ProductMediaModel image) async {
    final result = await getIt<MarketplaceRepository>().removeProductMedia(image.id);
    result.when(
      isSuccess: (_) {
        final value = List.of(existingImagesObs.getValue())
          ..removeWhere((e) => e.id == image.id);
        existingImagesObs.setValue(value);
        existingImagesObs.refresh();
      },
      isError: (error) => AppSnackBar.showSimpleToast(msg: error.message),
    );
  }

  void onLocationClick(BuildContext context) async {
    getIt<LoadingHelper>().showLoadingDialog();
    final loc = await getIt<Utilities>().getCurrentLocation(context);
    locationCubit.onLocationUpdated(
      LocationEntity(
        // Port Said, the app's home city, when the device gives nothing.
        lat: loc?.latitude ?? 31.2653,
        lng: loc?.longitude ?? 32.3019,
        address: location.text,
      ),
    );
    getIt<LoadingHelper>().dismissDialog();
    if (!context.mounted) return;
    await Navigator.of(context).push(
      CupertinoPageRoute(
        builder: (cxt) => BlocProvider.value(value: locationCubit, child: const LocationAddress()),
      ),
    );
  }

  Future<void> submit(BuildContext context) async {
    final t = Translate.of(context);
    if (totalImages == 0) {
      AppSnackBar.showSimpleToast(msg: t.market_pls_add_image);
      return;
    }
    if ((catObs.getValue() ?? '').isEmpty) {
      AppSnackBar.showSimpleToast(msg: t.market_pls_select_cat);
      return;
    }
    if (!(formKey.currentState?.validate() ?? false)) return;

    final repository = getIt<MarketplaceRepository>();
    final params = _params();
    final result = isEditing
        ? await repository.editProduct(params, keepExistingMainImage: _keepMainImage)
        : await repository.addProduct(params);
    if (!context.mounted) return;
    result.when(
      isSuccess: (_) {
        AppSnackBar.showSimpleToast(
          msg: isEditing ? t.market_product_updated : t.market_product_added,
          type: ToastType.success,
        );
        AutoRouter.of(context).pop(true);
      },
      isError: (error) => AppSnackBar.showSimpleToast(msg: error.message),
    );
  }

  ProductParams _params() => ProductParams(
        id: editing?.product.id,
        name: titleController.text.trim(),
        description: descController.text.trim(),
        price: num.tryParse(priceController.text.trim()) ?? 0,
        departmentId: catObs.getValue(),
        subDepartment: catObs.getValue(),
        isAuction: isAuctionObs.getValue(),
        condition: conditionObs.getValue(),
        isNegotiable: isNegotiableObs.getValue(),
        hasComments: hasCommentsObs.getValue(),
        hasAuctionComments: isAuctionObs.getValue(),
        phone: phoneController.text.trim(),
        lat: locationCubit.state.model?.lat.toString(),
        lng: locationCubit.state.model?.lng.toString(),
        address: location.text.trim(),
        placeId: editing?.product.placeId,
        images: imagesObs.getValue(),
      );

  void dispose() {
    titleController.dispose();
    descController.dispose();
    priceController.dispose();
    phoneController.dispose();
    location.dispose();
  }
}
