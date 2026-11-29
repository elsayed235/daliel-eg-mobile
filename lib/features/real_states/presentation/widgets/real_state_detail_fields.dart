import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/helpers/validator.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/GenericTextField.dart';

/// Price, area, rooms, bathrooms and floor on the add / edit property form.
///
/// One widget shared by both screens so they cannot drift apart. Everything
/// here is optional: a seller who only knows the price should still be able
/// to post, so none of these block the form.
class RealStateDetailFields extends StatelessWidget {
  final TextEditingController price;
  final TextEditingController area;
  final TextEditingController rooms;
  final TextEditingController bathrooms;
  final TextEditingController floor;

  const RealStateDetailFields({
    super.key,
    required this.price,
    required this.area,
    required this.rooms,
    required this.bathrooms,
    required this.floor,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Label(t.market_product_price),
        GenericTextField(
          fillColor: colors.surface,
          fieldTypes: FieldTypes.normal,
          type: TextInputType.number,
          action: TextInputAction.next,
          controller: price,
          validate: (value) => value!.noValidate(),
          hint: t.market_product_price,
          suffixIcon: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Center(
              child: Text(t.market_egp, style: AppTextStyle.s13_w500(color: colors.textColor)),
            ),
          ),
          margin: const EdgeInsets.only(bottom: 2),
        ),
        _Label(t.re_details),
        Row(
          children: [
            Expanded(child: _NumberField(controller: area, hint: t.re_area_label)),
            const SizedBox(width: 10),
            Expanded(child: _NumberField(controller: rooms, hint: t.re_rooms_label)),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: _NumberField(controller: bathrooms, hint: t.re_bathrooms_label)),
            const SizedBox(width: 10),
            Expanded(child: _NumberField(controller: floor, hint: t.re_floor_label)),
          ],
        ),
      ],
    );
  }
}

class _NumberField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;

  const _NumberField({required this.controller, required this.hint});

  @override
  Widget build(BuildContext context) {
    return GenericTextField(
      fillColor: context.colors.surface,
      fieldTypes: FieldTypes.normal,
      type: TextInputType.number,
      action: TextInputAction.next,
      controller: controller,
      validate: (value) => value!.noValidate(),
      hint: hint,
      margin: EdgeInsets.zero,
    );
  }
}

class _Label extends StatelessWidget {
  final String text;

  const _Label(this.text);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 16, bottom: 8),
        child: Text(text, style: AppTextStyle.s14_w600(color: context.colors.ink)),
      );
}
