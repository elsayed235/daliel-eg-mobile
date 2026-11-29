import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/app_button.dart';
import 'package:flutter_tdd/features/marketplace/presentation/pages/marketplace/marketplace_controller.dart';

/// Filters as a bottom sheet (same pattern as the app's settings sheet).
/// `GetProductsByFilters` takes a price range, a department and a name, so the
/// sheet only offers what the server can actually apply — the department is
/// already a row of chips, and the name is the search field.
Future<void> showMarketFilterSheet(BuildContext context, MarketplaceController controller) {
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    backgroundColor: context.colors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
    ),
    builder: (_) => _MarketFilterSheet(controller: controller),
  );
}

/// The slider needs a ceiling. Leaving the range at its maximum sends no
/// `PriceTo` at all, so pricier listings stay reachable.
const double _maxPrice = 100000;

class _MarketFilterSheet extends StatefulWidget {
  final MarketplaceController controller;

  const _MarketFilterSheet({required this.controller});

  @override
  State<_MarketFilterSheet> createState() => _MarketFilterSheetState();
}

class _MarketFilterSheetState extends State<_MarketFilterSheet> {
  late RangeValues _price;

  @override
  void initState() {
    _price = widget.controller.priceObs.getValue() ?? const RangeValues(0, _maxPrice);
    super.initState();
  }

  bool get _touched => _price.start > 0 || _price.end < _maxPrice;

  void _apply() {
    widget.controller.applyFilters(price: _touched ? _price : null);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(t.market_filters, style: AppTextStyle.s18_w700(color: colors.ink)),
                ),
                TextButton(
                  onPressed: () => setState(() => _price = const RangeValues(0, _maxPrice)),
                  child: Text(
                    t.market_reset,
                    style: AppTextStyle.s13_w500(color: colors.primaryDeep),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Text(
                    t.market_price_range,
                    style: AppTextStyle.s13_w500(color: colors.textColor),
                  ),
                ),
                Text(
                  '${_price.start.round()} - ${_price.end.round()}${_price.end >= _maxPrice ? '+' : ''}',
                  style: AppTextStyle.s12_w500(color: colors.primaryDeep),
                ),
              ],
            ),
            RangeSlider(
              values: _price,
              min: 0,
              max: _maxPrice,
              divisions: 100,
              activeColor: colors.primary,
              inactiveColor: colors.offWhite,
              onChanged: (v) => setState(() => _price = v),
            ),
            const SizedBox(height: 18),
            AppTextButton.minCustom(
              onPressed: _apply,
              text: t.market_apply,
              bgColor: colors.primary,
              txtColor: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
