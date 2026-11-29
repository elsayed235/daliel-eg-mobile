import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';

String currentLang() => getIt<GlobalContext>()
    .context()
    .read<DeviceCubit>()
    .state
    .model
    .locale
    .languageCode;

/// Query for `GetProductsByFilters` (and, minus the filters, for
/// `GetProductsByUserId`). Only the filters the user actually set are sent, so
/// the server can tell "no filter" from "filter = 0".
class GetProductsParams {
  /// Department (category) id — a Guid string.
  String? departmentId;
  int? placeId;
  String? name;
  num? priceFrom;
  num? priceTo;
  int pageNumber;
  int pageSize;

  GetProductsParams({
    this.departmentId,
    this.placeId,
    this.name,
    this.priceFrom,
    this.priceTo,
    this.pageNumber = 1,
    this.pageSize = 20,
  });

  GetProductsParams copyWith({
    String? departmentId,
    int? placeId,
    String? name,
    num? priceFrom,
    num? priceTo,
    int? pageNumber,
    bool clearDepartment = false,
    bool clearPrice = false,
  }) {
    return GetProductsParams(
      departmentId: clearDepartment ? null : (departmentId ?? this.departmentId),
      placeId: placeId ?? this.placeId,
      name: name ?? this.name,
      priceFrom: clearPrice ? null : (priceFrom ?? this.priceFrom),
      priceTo: clearPrice ? null : (priceTo ?? this.priceTo),
      pageNumber: pageNumber ?? this.pageNumber,
      pageSize: pageSize,
    );
  }

  String toQueryParams() {
    final parts = <String>[
      'PageNumber=$pageNumber',
      'PageSize=$pageSize',
      'lang=${currentLang()}',
      if ((departmentId ?? '').isNotEmpty) 'DepartmentId=$departmentId',
      if (placeId != null) 'PlaceId=$placeId',
      if ((name ?? '').trim().isNotEmpty) 'Name=${Uri.encodeQueryComponent(name!.trim())}',
      if (priceFrom != null) 'PriceFrom=$priceFrom',
      if (priceTo != null) 'PriceTo=$priceTo',
    ];
    return '?${parts.join('&')}';
  }
}
