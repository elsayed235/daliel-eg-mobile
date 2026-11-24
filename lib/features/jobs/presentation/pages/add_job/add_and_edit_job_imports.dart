

import 'package:auto_route/annotations.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rounded_date_picker/flutter_rounded_date_picker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';
import 'package:flutter_tdd/core/helpers/utilities.dart';
import 'package:flutter_tdd/core/helpers/validator.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/GenericTextField.dart';
import 'package:flutter_tdd/core/widgets/app_button.dart';
import 'package:flutter_tdd/core/widgets/location_filed_widget.dart';
import 'package:flutter_tdd/features/general/presentation/pages/location_address/location_cubit/location_cubit.dart';
import 'package:flutter_tdd/features/jobs/data/models/job_model/job_model.dart';
import 'package:flutter_tdd/features/jobs/domain/entities/add_job_entity.dart';
import 'package:flutter_tdd/features/jobs/domain/entities/update_job_entity.dart';
import 'package:flutter_tdd/features/jobs/domain/repositories/jobs_repositories.dart';
import 'package:flutter_tdd/features/jobs/presentation/widgets/job_page_app_bar_widget.dart';
import 'package:flutter_tdd/features/jobs/presentation/widgets/price_range_slider_widget.dart';
import 'package:intl/intl.dart';

part 'add_and_edit_job_controller.dart';
part 'add_and_edit_job.dart';