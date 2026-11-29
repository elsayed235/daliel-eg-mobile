import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/helpers/validator.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/requester/consumer/requester_consumer.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/GenericTextField.dart';
import 'package:flutter_tdd/core/widgets/app_button.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/core/widgets/default_app_bar.dart';
import 'package:flutter_tdd/features/general/presentation/pages/location_address/location_cubit/location_cubit.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_cat_model/product_cat_model.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_details_model/product_details_model.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_model/product_model.dart';
import 'package:flutter_tdd/features/marketplace/domain/entities/get_products_params.dart';
import 'package:flutter_tdd/features/marketplace/presentation/pages/add_product/add_product_controller.dart';
import 'package:flutter_tdd/features/marketplace/presentation/pages/add_product/widgets/product_images_picker.dart';
import 'package:flutter_tdd/features/marketplace/presentation/widgets/product_cat_chips.dart';

/// Post a listing. Single scroll, one decision per block, in the order a
/// seller thinks: photos → what it is → how much → where → how to reach me.
@RoutePage(name: 'AddProductRoute')
class AddProduct extends StatefulWidget {
  const AddProduct({super.key});

  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  late final AddProductController controller;

  @override
  void initState() {
    controller = AddProductController();
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ProductForm(controller: controller);
}

/// Edit an existing listing — same form, prefilled.
@RoutePage(name: 'EditProductRoute')
class EditProduct extends StatefulWidget {
  final ProductDetailsModel item;

  const EditProduct({super.key, required this.item});

  @override
  State<EditProduct> createState() => _EditProductState();
}

class _EditProductState extends State<EditProduct> {
  late final AddProductController controller;

  @override
  void initState() {
    controller = AddProductController(editing: widget.item);
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ProductForm(controller: controller);
}

class ProductForm extends StatelessWidget {
  final AddProductController controller;

  const ProductForm({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    return Scaffold(
      backgroundColor: colors.background,
      appBar: DefaultAppBar(
        title: controller.isEditing ? t.market_edit_product : t.market_add_product,
      ),
      body: Form(
        key: controller.formKey,
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            _Label(t.market_product_images),
            ProductImagesPicker(controller: controller),
            _Label(t.market_product_cat),
            // Chips, not a dropdown: the departments are image-first, so the
            // picker shows the same artwork the marketplace shows.
            _CatPicker(controller: controller),
            _Label(t.market_product_title),
            GenericTextField(
              fillColor: colors.surface,
              fieldTypes: FieldTypes.normal,
              type: TextInputType.text,
              action: TextInputAction.next,
              controller: controller.titleController,
              validate: (value) => value!.validateEmpty(),
              hint: t.market_product_title,
              margin: const EdgeInsets.only(bottom: 2),
            ),
            _Label(t.market_product_desc),
            GenericTextField(
              fillColor: colors.surface,
              fieldTypes: FieldTypes.rich,
              type: TextInputType.multiline,
              max: 5,
              action: TextInputAction.newline,
              controller: controller.descController,
              validate: (value) => value!.validateEmpty(),
              hint: t.market_product_desc,
              margin: const EdgeInsets.only(bottom: 2),
            ),
            _Label(t.market_product_price),
            GenericTextField(
              fillColor: colors.surface,
              fieldTypes: FieldTypes.normal,
              type: TextInputType.number,
              action: TextInputAction.next,
              controller: controller.priceController,
              validate: (value) => value!.validateEmpty(),
              hint: t.market_product_price,
              suffixIcon: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Center(
                  child: Text(
                    t.market_egp,
                    style: AppTextStyle.s13_w500(color: colors.textColor),
                  ),
                ),
              ),
              margin: const EdgeInsets.only(bottom: 2),
            ),
            const SizedBox(height: 10),
            _SwitchRow(label: t.market_negotiable, observable: controller.isNegotiableObs),
            _Label(t.market_product_condition),
            _Segmented(
              observable: controller.conditionObs,
              options: [
                (ProductConditions.brandNew, t.market_condition_new),
                (ProductConditions.used, t.market_condition_used),
              ],
            ),
            const SizedBox(height: 12),
            _SwitchRow(label: t.market_is_auction, observable: controller.isAuctionObs),
            const SizedBox(height: 10),
            _SwitchRow(label: t.market_allow_comments, observable: controller.hasCommentsObs),
            _Label(t.location_on_map),
            BlocConsumer<LocationCubit, LocationState>(
              bloc: controller.locationCubit,
              listener: (context, state) {
                final address = state.model?.address ?? "";
                if (address.isNotEmpty) controller.location.text = address;
              },
              builder: (context, state) => GenericTextField(
                fieldTypes: FieldTypes.clickable,
                hint: t.location_on_map,
                controller: controller.location,
                validate: (value) => value!.validateEmpty(),
                type: TextInputType.text,
                action: TextInputAction.next,
                fillColor: colors.surface,
                suffixIcon: AppIcon(AppIcons.myLocation, size: 20, color: colors.primary),
                margin: const EdgeInsets.only(bottom: 2),
                onTab: () => controller.onLocationClick(context),
              ),
            ),
            _Label(t.mobile_number),
            GenericTextField(
              fieldTypes: FieldTypes.normal,
              controller: controller.phoneController,
              type: TextInputType.phone,
              action: TextInputAction.done,
              validate: (value) => value!.validatePhone(),
              fillColor: colors.surface,
              hint: t.mobile_number,
              margin: const EdgeInsets.only(bottom: 2),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.fromLTRB(20, 10, 20, 10 + MediaQuery.paddingOf(context).bottom),
        child: AppTextButton.minCustom(
          onPressed: () => controller.submit(context),
          text: controller.isEditing ? t.save : t.add,
          bgColor: colors.primary,
          txtColor: Colors.white,
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;

  const _Label(this.text);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 18, bottom: 8),
        child: Text(text, style: AppTextStyle.s14_w600(color: context.colors.ink)),
      );
}

/// The department picker. Chips bleed to the screen edges, so it cancels the
/// list's side padding with an [OverflowBox].
class _CatPicker extends StatelessWidget {
  final AddProductController controller;

  const _CatPicker({required this.controller});

  @override
  Widget build(BuildContext context) {
    final lang = currentLang();
    return OverflowBox(
      maxWidth: MediaQuery.sizeOf(context).width,
      child: SizedBox(
        height: ProductCatChips.height,
        child: ObsValueConsumer<String?>(
          observable: controller.catObs,
          builder: (context, selected) => RequesterConsumer<List<ProductCatModel>>(
            requester: controller.catsRequester,
            successBuilder: (context, data, isLoading) {
              final cats = data.where((e) => !e.isAll).toList();
              return ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: cats.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) => _CatChip(
                  label: cats[index].name(lang),
                  selected: cats[index].id == selected,
                  onTap: () {
                    controller.catObs.setValue(cats[index].id);
                    controller.catObs.refresh();
                  },
                ),
              );
            },
            failureBuilder: (context, error, callback) => const SizedBox.shrink(),
            loadingBuilder: (context) => const SizedBox.shrink(),
          ),
        ),
      ),
    );
  }
}

class _CatChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _CatChip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? colors.primary : colors.surface,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: selected ? null : Border.all(color: colors.borderColor),
        ),
        child: Text(
          label,
          style: AppTextStyle.s13_w500(color: selected ? Colors.white : colors.ink)
              .copyWith(fontWeight: selected ? FontWeight.w700 : FontWeight.w500),
        ),
      ),
    );
  }
}

class _SwitchRow extends StatelessWidget {
  final String label;
  final ObsValue<bool> observable;

  const _SwitchRow({required this.label, required this.observable});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ObsValueConsumer<bool>(
      observable: observable,
      builder: (context, value) => Container(
        padding: const EdgeInsetsDirectional.only(start: 16, end: 8),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: colors.borderColor),
        ),
        child: Row(
          children: [
            Expanded(child: Text(label, style: AppTextStyle.s14_w500(color: colors.ink))),
            Switch(
              value: value,
              activeColor: Colors.white,
              activeTrackColor: colors.primary,
              onChanged: (v) {
                observable.setValue(v);
                observable.refresh();
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Two-option pill switch (new / used). Clearer than a dropdown for a choice
/// with exactly two answers, and it matches the chips used elsewhere.
class _Segmented extends StatelessWidget {
  final ObsValue<int> observable;
  final List<(int, String)> options;

  const _Segmented({required this.observable, required this.options});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ObsValueConsumer<int>(
      observable: observable,
      builder: (context, value) => Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: colors.offWhite,
          borderRadius: BorderRadius.circular(AppRadius.pill),
        ),
        child: Row(
          children: [
            for (final (optionValue, label) in options)
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    observable.setValue(optionValue);
                    observable.refresh();
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: value == optionValue ? colors.surface : Colors.transparent,
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                      boxShadow: value == optionValue
                          ? [
                              BoxShadow(
                                color: colors.shadowColor,
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              )
                            ]
                          : const [],
                    ),
                    child: Text(
                      label,
                      style: AppTextStyle.s13_w500(
                        color: value == optionValue ? colors.ink : colors.textColor,
                      ).copyWith(
                        fontWeight: value == optionValue ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
