import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
import 'package:flutter_tdd/features/home/presentation/pages/home/tabs/main_screen/widgets/main_screen_w_imports.dart';

import '../../../../core/constants/gaps.dart';

class PlaceItemWidget extends StatelessWidget {
  final PlaceModel? model;
  final VoidCallback? onTap;
  final bool isMyPlace;
  final EdgeInsets? margin;
  final EdgeInsets? cardMargin;

  final VoidCallback? refresh;

  final VoidCallback? deletePlace;

  final VoidCallback onRecallData;

  const PlaceItemWidget({
    super.key,
    this.model,
    this.onTap,
    this.margin,
    this.refresh,
    this.cardMargin,
    this.deletePlace,
    required this.isMyPlace,
    required this.onRecallData,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        await AutoRouter.of(context).push<bool>(
          PlaceDetailsRoute(id: model!.id!, isMyPlace: isMyPlace),
        );
        onRecallData.call();
      },
      child: Container(
        margin: cardMargin,
        padding: isMyPlace ? const EdgeInsets.only(bottom: 0) : margin,
        width: MediaQuery.of(context).size.width,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PlaceItemImgWidget(
              model: model,
              onTap: onTap,
              isMyPlace: isMyPlace,
              refresh: refresh ?? () {},
              deletePlace: deletePlace ?? () {},
            ),
            PlaceDescWidget(
              placeName: model?.name ?? "",
              placeRate: model?.totalRatings.toString() ?? "",
              countViews: model!.countView.toString(),
              rate: model?.rate?.toDouble() ?? 0.0,
            ),
            PlaceLocationNameWidget(model: model),
            Gaps.vGap10,
          ],
        ),
      ),
    );
  }
}
