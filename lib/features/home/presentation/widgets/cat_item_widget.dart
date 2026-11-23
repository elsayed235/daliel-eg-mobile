import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/features/home/data/models/cat_model/cat_model.dart';
import 'package:flutter_tdd/res.dart';

import '../../../../core/constants/gaps.dart';
import '../../../../core/theme/text/app_text_style.dart';
import '../../../../core/widgets/CachedImage.dart';

class CatItemWidget extends StatelessWidget {
  final CatModel cat;
  final VoidCallback onTap;
  final bool isLocalImg;

  const CatItemWidget({super.key, required this.cat, required this.onTap, this.isLocalImg = false});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xffF9FAFB),
              borderRadius: BorderRadius.circular(10),
            ),
            width: 90,
            height: 70,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Visibility(
                  visible: isLocalImg,
                  replacement: CachedImage(
                    width: 55,
                    zoomImage: false,
                    height: 40,
                    url: cat.img ?? '',
                    borderRadius: BorderRadius.circular(10).r,
                    placeHolder: Image.asset(Res.logo),
                  ),
                  child: SvgPicture.asset(
                    cat.img ?? Res.logo,
                    width: 55,
                    height: 40,
                  ),
                ),
              ],
            ),
          ),
          Gaps.vGap5,
          FittedBox(
            child: Text(
              cat.name ?? "",
              style: AppTextStyle.s12_w500(color: context.colors.black),
            ),
          )
        ],
      ),
    );
  }
}
