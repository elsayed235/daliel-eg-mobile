import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/custom_tab_bar.dart';
import 'package:flutter_tdd/core/widgets/default_app_bar.dart';
import 'package:flutter_tdd/features/profile/presentation/pages/more/widgets/more_w_imports.dart';
import 'package:flutter_tdd/features/real_states/domain/entities/get_real_e_states_params.dart';
import 'package:flutter_tdd/features/real_states/domain/repository/real_states_repositrory.dart';
import 'package:flutter_tdd/features/real_states/domain/requesters/get_real_states_requester.dart';
import 'package:flutter_tdd/features/real_states/presentation/pages/real_states/widgets/real_states_w_imports.dart';

part 'real_states_controller.dart';
part 'real_states.dart';