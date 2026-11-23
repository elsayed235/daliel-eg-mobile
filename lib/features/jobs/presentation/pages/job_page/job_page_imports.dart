

import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/loading_helper.dart';
import 'package:flutter_tdd/core/helpers/utilities.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/requester/consumer/requester_consumer.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/bottom_sheet_views/app_bottom_sheets.dart';
import 'package:flutter_tdd/features/auth/presentation/manager/user_cubit/user_cubit.dart';
import 'package:flutter_tdd/features/general/domain/entities/location_entity.dart';
import 'package:flutter_tdd/features/general/presentation/pages/location_address/LocationAddressImports.dart';
import 'package:flutter_tdd/features/general/presentation/pages/location_address/location_cubit/location_cubit.dart';
import 'package:flutter_tdd/features/jobs/data/models/job_model/job_model.dart';
import 'package:flutter_tdd/features/jobs/domain/entities/jobs_list_entity.dart';
import 'package:flutter_tdd/features/jobs/domain/repositories/jobs_repositories.dart';
import 'package:flutter_tdd/features/jobs/domain/requesters/jobs_list_requester.dart';
import 'package:flutter_tdd/features/jobs/presentation/pages/job_page/widgets/job_page_widget_imports.dart';
import 'package:flutter_tdd/features/jobs/presentation/widgets/filter_bottom_sheet_widget.dart';
import 'package:flutter_tdd/features/jobs/presentation/widgets/job_details_bottom_wheet_widget.dart';
import 'package:flutter_tdd/features/jobs/presentation/widgets/job_item_shimmer.dart';
import 'package:flutter_tdd/features/jobs/presentation/widgets/job_item_widget.dart';
import 'package:flutter_tdd/features/jobs/presentation/widgets/job_page_app_bar_widget.dart';
import 'package:flutter_tdd/features/jobs/presentation/widgets/no_jobs_found_widget.dart';
import 'package:flutter_tdd/features/profile/presentation/pages/more/widgets/more_w_imports.dart';


part'job_page.dart';
part'job_page_controller.dart';