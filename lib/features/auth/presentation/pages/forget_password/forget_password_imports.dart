import 'package:flutter_tdd/features/auth/presentation/pages/active_account/otp_session.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/bloc/base_bloc/base_bloc.dart';
import 'package:flutter_tdd/core/constants/CustomButtonAnimation.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/features/auth/domain/repository/auth_repository.dart';
import 'package:flutter_tdd/features/auth/presentation/pages/forget_password/widgets/forget_password_widgets_imports.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/widgets/sections/auth_header.dart';
import 'package:flutter_tdd/features/auth/presentation/widgets/auth_app_bar_widget.dart';
import 'package:flutter_tdd/features/auth/presentation/widgets/auth_header_title_widget.dart';

import '../../../../../core/helpers/di.dart';
import '../../../domain/entities/forget_pass_params.dart';



part 'forget_password.dart';
part 'forget_password_controller.dart';