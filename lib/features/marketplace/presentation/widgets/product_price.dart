import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_model/product_model.dart';
import 'package:intl/intl.dart';

/// One place that decides how a price reads, so the card, the details page and
/// the "my listings" row never disagree. A price of 0 means the seller did not
/// set one, which reads as "ask for price".
class ProductPrice {
  ProductPrice._();

  static final NumberFormat _format = NumberFormat.decimalPattern('en');

  static String label(ProductModel product, BuildContext context) {
    if (product.price <= 0) return Translate.of(context).market_ask_price;
    return '${_format.format(product.price)} ${Translate.of(context).market_egp}';
  }
}

class ProductPriceText extends StatelessWidget {
  final ProductModel product;
  final double size;

  const ProductPriceText({super.key, required this.product, this.size = 15});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final style = size >= 20
        ? AppTextStyle.s20_w600(color: colors.primaryDeep)
        : size >= 16
            ? AppTextStyle.s16_w700(color: colors.primaryDeep)
            : AppTextStyle.s14_w700(color: colors.primaryDeep);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(
            ProductPrice.label(product, context),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        ),
        // On an auction the number is a starting bid, so say so next to it.
        if (product.isAuction && product.price > 0) ...[
          const SizedBox(width: 6),
          Text(
            Translate.of(context).market_starting_bid,
            maxLines: 1,
            style: AppTextStyle.s10_w500(color: colors.textColor),
          ),
        ],
      ],
    );
  }
}
