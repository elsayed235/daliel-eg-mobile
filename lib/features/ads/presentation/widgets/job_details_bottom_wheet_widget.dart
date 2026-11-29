import 'package:flutter/cupertino.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/helpers/contact_actions.dart';
import 'package:flutter_tdd/core/widgets/app_button.dart';
import 'package:flutter_tdd/features/jobs/data/models/job_model/job_model.dart';

class JobDetailsBottomSheetWidget extends StatelessWidget {
  final JobModel model;

  const JobDetailsBottomSheetWidget({
    super.key,
    required this.model,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
          color: context.colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(10))),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                      width: 30,
                      height: 30,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: context.colors.slightDeepGray.withOpacity(0.3),
                          shape: BoxShape.circle),
                      child: AppIcon(
                        AppIcons.close,
                        size: 20,
                        color: context.colors.black,
                      )),
                )
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${Translate.of(context).job} : ",
                  style: AppTextStyle.s16_w500(
                    color: context.colors.black,
                  ),
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.6,
                  child: Text(
                    model.title,
                    style: AppTextStyle.s16_w500(
                      color: context.colors.primary,
                    ).copyWith(
                      height: 1.3,
                    ),
                  ),
                ),
              ],
            ),
            Gaps.vGap15,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${Translate.of(context).salary} : ",
                  style: AppTextStyle.s16_w500(
                    color: context.colors.black,
                  ),
                ),
                SizedBox(
                    width: MediaQuery.of(context).size.width * 0.6,
                    child: Text(
                      model.salary ==  0 ? Translate.s.not_specified : model.salary.toString(),
                      style: AppTextStyle.s16_w500(
                        color: context.colors.primary,
                      ).copyWith(
                        height: 1.3,
                      ),
                    )),
              ],
            ),
            Gaps.vGap15,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${Translate.of(context).location} : ",
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.s15_w400(color: context.colors.black),
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.75,
                  child: Text(
                    model.location ?? "",
                    style: AppTextStyle.s14_w600(color: context.colors.primary)
                        .copyWith(
                      height: 1.3,
                    ),
                  ),
                ),
              ],
            ),
            Gaps.vGap15,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${Translate.of(context).started_date} : ",
                  style: AppTextStyle.s15_w400(color: context.colors.black),
                ),
                Text(
                  getDateConverted(model.date),
                  style: AppTextStyle.s14_w600(color: context.colors.primary),
                ),
              ],
            ),
            Gaps.vGap15,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${Translate.of(context).end_date} : ",
                  style: AppTextStyle.s15_w400(color: context.colors.black),
                ),
                Text(
                  getDateConverted(model.expireDate),
                  style: AppTextStyle.s14_w600(color: context.colors.primary),
                ),
              ],
            ),
            Gaps.vGap15,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${Translate.of(context).description} : ",
                  style: AppTextStyle.s15_w400(color: context.colors.black),
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.6,
                  child: Text(
                    model.description,
                    style: AppTextStyle.s15_w400(
                            color: context.colors.slightDeepGray.withOpacity(0.7))
                        .copyWith(height: 1.3),
                  ),
                ),
              ],
            ),
            Gaps.vGap15,
            // How to actually apply. The job endpoints carried no contact
            // details at all before, so an ad could be read and nothing more.
            _JobContactBar(model: model),
          ],
        ),
      ),
    );
  }

  String getDateConverted(String date) {
    DateTime dateTime = DateTime.parse(date);
    String convertedDate =
        "${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}";
    return convertedDate;
  }
}

/// Call / WhatsApp the employer. Hidden entirely when no number was given,
/// rather than showing buttons that do nothing.
class _JobContactBar extends StatelessWidget {
  final JobModel model;

  const _JobContactBar({required this.model});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = Translate.of(context);
    final phone = ContactActions.isValidPhone(model.phone) ? model.phone : null;
    final whatsapp =
        ContactActions.isValidPhone(model.whatsapp) ? model.whatsapp : phone;
    if (phone == null && whatsapp == null) return const SizedBox.shrink();

    final message = '${t.job_apply}: ${model.title}';
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          if (whatsapp != null)
            Expanded(
              child: AppTextButton.minCustom(
                onPressed: () => ContactActions.whatsApp(whatsapp, message: message),
                text: t.whatsapp,
                bgColor: colors.primary,
                txtColor: Colors.white,
              ),
            ),
          if (whatsapp != null && phone != null) const SizedBox(width: 10),
          if (phone != null)
            Expanded(
              child: AppTextButton.minCustom(
                onPressed: () => ContactActions.call(phone),
                text: t.call,
                bgColor: colors.offWhite,
                txtColor: colors.ink,
              ),
            ),
        ],
      ),
    );
  }
}
