import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/routes/router_imports.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'dart:convert';
import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_phoenix/flutter_phoenix.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/features/auth/data/models/user_model/user_model.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/features/auth/presentation/manager/user_cubit/user_cubit.dart';
import 'package:flutter_tdd/features/notifications/domain/repository/notifications_repository.dart';
import 'package:flutter_tdd/features/profile/domain/subscription_alerts.dart';
import 'package:flutter_tdd/features/auth/presentation/pages/register/widgets/input_header_widget.dart';
import 'package:flutter_tdd/features/places/presenation/widgets/build_app_bar_icon.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'widgets/settings_w_imports.dart';

part 'settings.dart';
part 'settings_controller.dart';
part 'settings_sheet.dart';