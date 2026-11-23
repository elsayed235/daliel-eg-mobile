import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/constants/CustomButtonAnimation.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/global_state.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/features/auth/domain/entities/change_pass_params.dart';
import 'package:flutter_tdd/features/auth/domain/entities/logout_params.dart';
import 'package:flutter_tdd/features/auth/domain/repository/auth_repository.dart';
import 'package:flutter_tdd/features/profile/domain/repository/profile_repository.dart';

import '../../../../../core/helpers/get_device_id.dart';
import '../../../../../core/helpers/shered_pref_services.dart';
import '../../../../../core/routes/router_imports.gr.dart';
import '../../manager/user_cubit/user_cubit.dart';
import 'widgets/change_pass_w_imports.dart';

part 'change_pass.dart';
part 'change_pass_controller.dart';