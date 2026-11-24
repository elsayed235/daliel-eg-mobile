import 'package:flutter/cupertino.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/features/auth/presentation/manager/user_cubit/user_cubit.dart';
import 'package:flutter_tdd/features/jobs/data/models/job_model/job_model.dart';

class JobItemWidget extends StatelessWidget {
  final JobModel model;
  final Function() onRemoveJob;
  final Function() sesDetails;
  final Function()? editJob;
  final bool myJobs;

  const JobItemWidget({
    super.key,
    required this.onRemoveJob,
    required this.model,
    required this.sesDetails,
    this.editJob,
    required this.myJobs,
  });

  @override
  Widget build(BuildContext context) {
    var userId = context.read<UserCubit>().state.model?.id ?? "";
    var showLoadingObs = ObsValue<bool?>.withInit(null);
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: context.colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: context.colors.greyWhite.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            offset: const Offset(2, 2),
            color: context.colors.slightDeepGray.withOpacity(0.1),
            blurRadius: 1,
            spreadRadius: 2,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.6,
                child: Text(
                  model.title,
                  style: AppTextStyle.s16_w500(color: context.colors.black)
                      .copyWith(
                    height: 1.3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              const Spacer(),
              Visibility(
                visible: context.read<DeviceCubit>().state.model.auth && myJobs,
                replacement: Gaps.empty,
                child: InkWell(
                  onTap: editJob,
                  child: AppIcon(
                    AppIcons.edit,
                    color: context.colors.ink,
                  ),
                ),
              ),
              Gaps.hGap15,
              ObsValueConsumer(
                observable: showLoadingObs,
                builder: (context, value) {
                  return Visibility(
                    visible: value ?? true,
                    replacement: const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                        )),
                    child: Visibility(
                      visible: context.read<DeviceCubit>().state.model.auth &&
                          myJobs,
                      child: InkWell(
                        onTap: () async =>
                            await duringRemoveJob(showLoadingObs),
                        child: const AppIcon(
                          AppIcons.trash,
                          color: Colors.red,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
          Gaps.vGap10,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width * .6,
                child: Text(
                  model.description,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.s12_w400(
                    color: context.colors.slightDeepGray,
                  ).copyWith(
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              InkWell(
                onTap: sesDetails,
                child: Text(
                  Translate.of(context).see_details,
                  style: AppTextStyle.s14_w400(color: context.colors.primary),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Future<void> duringRemoveJob(ObsValue<bool?> showLoadingObs) async {
    showLoadingObs.setValue(false);
    showLoadingObs.refresh();
    await onRemoveJob();
    showLoadingObs.setValue(true);
    showLoadingObs.refresh();
  }
}
