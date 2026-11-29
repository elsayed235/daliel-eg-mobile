import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_cat_model.freezed.dart';
part 'product_cat_model.g.dart';

/// A marketplace category. On the server these are **Departments**
/// (`ListDepartmentWithTree`), a separate tree from the place categories, and
/// every one of them carries the image the admin uploaded — which is what the
/// UI draws. There is no local icon table for them.
@freezed
class ProductCatModel with _$ProductCatModel {
  const ProductCatModel._();

  @JsonSerializable(explicitToJson: true)
  const factory ProductCatModel({
    required String id,
    String? nameAr,
    String? nameEn,
    String? img,

    /// Parent department, null for a top-level one.
    String? departmentId,
    @Default(false) bool hasProduct,

    /// The server's "all" pseudo-department.
    @Default(false) bool isAll,
    @Default([]) List<ProductCatModel> subDepartments,
  }) = _ProductCatModel;

  factory ProductCatModel.fromJson(Map<String, dynamic> json) =>
      _$ProductCatModelFromJson(json);

  String name(String lang) =>
      (lang == 'ar' ? nameAr : nameEn) ?? nameAr ?? nameEn ?? '';
}
