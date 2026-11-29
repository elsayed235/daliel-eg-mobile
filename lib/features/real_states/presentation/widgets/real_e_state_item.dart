import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/widgets/app_button.dart';
import 'package:flutter_tdd/features/auth/presentation/manager/user_cubit/user_cubit.dart';
import 'package:flutter_tdd/features/general/data/models/about_us_model/about_us_model.dart';
import 'package:flutter_tdd/features/real_states/presentation/pages/add_real_state/add_real_state_imports.dart';
import 'package:flutter_tdd/features/real_states/presentation/pages/edit_real_state/edit_real_state_imports.dart';
import 'package:flutter_tdd/features/real_states/presentation/pages/real_e_state_details/real_e_state_details_imports.dart';

import '../../../../core/constants/gaps.dart';
import '../../../../core/theme/text/app_text_style.dart';
import '../../../../core/widgets/CachedImage.dart';
import '../../data/models/real_state_model/real_state_model.dart';
import 'real_state_facts.dart';

class RealEStateItemWidget extends StatelessWidget {
  final RealStateModel model;
  final VoidCallback? onTapEdit;
  final VoidCallback? onTapDelete;
  final bool isLastIndex;

  const RealEStateItemWidget({
    super.key,
    required this.model,
    this.onTapEdit,
    this.onTapDelete,
    required this.isLastIndex,
  });

  @override
  Widget build(BuildContext context) {
    String userId = context.read<UserCubit>().state.model?.id??'';
    return GestureDetector(
      onTap: () =>
          AutoRouter.of(context).push(RealEstateDetailsRoute(model: model)),
      child: Container(
        margin: isLastIndex
            ? const EdgeInsets.only(
          top: 10,
                bottom: 90,
                left: 10,
                right: 10,
              )
            : const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 10,
              ),
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          color: context.colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: context.colors.greyWhite,
            width: 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.only(
                bottom: 10,
              ),
              child: Stack(
                children: [
                  CachedImage(
                    zoomImage: false,
                    alignment: Alignment.bottomRight,
                    borderWidth: 0,
                    width: MediaQuery.of(context).size.width,
                    height: 200,
                    url: model.images.first.image,
                    fit: BoxFit.fill,
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(10)),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Row(
                      children: [
                        const Spacer(),
                        Visibility(
                          visible: model.userId == userId,
                          child: InkWell(
                            onTap: onTapDelete,
                            child: Container(
                              padding: const EdgeInsets.all(10).r,
                              decoration: BoxDecoration(
                                color: context.colors.primary.withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: const AppIcon(
                                AppIcons.trash,
                                color: Colors.red,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 10.w,
                        ),
                        Visibility(
                          visible: context.read<DeviceCubit>().state.model.auth && model.userId == userId,
                          child: InkWell(
                            onTap: () async {
                              await AutoRouter.of(context).push(
                                EditRealStateRoute(model: model),
                              );
                              onTapEdit?.call();
                            },
                            child: Container(
                              padding: const EdgeInsets.all(10).r,
                              decoration: BoxDecoration(
                                color: context.colors.primary.withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: AppIcon(
                                AppIcons.edit,
                                color: context.colors.white,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      model.title ?? "",
                      style: AppTextStyle.s14_w500(color: context.colors.black)
                          .copyWith(
                        overflow: TextOverflow.ellipsis,
                        height: 1.5,
                      ),
                    ),
                  ),
                  Gaps.hGap8,
                  // The price is the first thing anyone looks at on a
                  // property ad; it simply was not there before.
                  if ((model.price ?? 0) > 0)
                    Text(
                      RealStateFacts.price(model.price!, context),
                      style: AppTextStyle.s14_w700(color: context.colors.primaryDeep),
                    ),
                ],
              ),
            ),
            RealStateFacts(model: model),
            Container(
              margin: const EdgeInsets.symmetric(vertical: 7).r,
              width: MediaQuery.of(context).size.width - 20,
              height: 2,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(.1),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      model.type == 0
                          ? Translate.of(context).rent
                          : Translate.of(context).ownerShip,
                      style: AppTextStyle.s12_w400(
                        color: context.colors.black,
                      ),
                    ),
                  ),
                  Text(
                    "${model.distance.toInt()} ${Translate.of(context).km}",
                    style: AppTextStyle.s12_w500(
                      color: context.colors.black,
                    ).copyWith(
                      overflow: TextOverflow.clip,
                    ),
                  ),
                  SizedBox(width: 5.w),
                  AppIcon(
                    AppIcons.location,
                    size: 20,
                    color: context.colors.primary,
                  ),
                ],
              ),
            ),
            if (model.location != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  model.location ?? "",
                  style:
                      const AppTextStyle.s12_w400(color: Colors.grey).copyWith(
                    overflow: TextOverflow.ellipsis,
                    height: 2,
                  ),
                ),
              ),
            Container(
              height: 40,
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: AppTextButton.maxCustom(
                onPressed: () => AutoRouter.of(context).push(
                  RealEstateDetailsRoute(
                    model: model,
                  ),
                ),
                text: Translate.of(context).visit,
                bgColor: context.colors.primary,
                txtColor: context.colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
