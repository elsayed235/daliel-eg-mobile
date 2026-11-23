
import 'dart:convert';

import 'package:auto_route/annotations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/get_device_id.dart';
import 'package:flutter_tdd/core/helpers/global_context.dart';
import 'package:flutter_tdd/core/helpers/utilities.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/features/auth/domain/entities/social_login_params.dart';
import 'package:flutter_tdd/features/auth/domain/repository/auth_repository.dart';
import 'package:flutter_tdd/features/auth/presentation/manager/user_cubit/user_cubit.dart';
import 'package:flutter_tdd/features/auth/presentation/pages/forget_password/forget_password_imports.dart';
import 'package:flutter_tdd/features/auth/presentation/pages/intro/intro_imports.dart';
import 'package:flutter_tdd/features/auth/presentation/pages/login/login_imports.dart';
import 'package:flutter_tdd/features/auth/presentation/pages/register/register_imports.dart';
import 'package:flutter_tdd/features/profile/presentation/pages/more/more_imports.dart';
import 'package:flutter_tdd/features/profile/presentation/pages/more/widgets/more_w_imports.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../auth/data/models/user_model/user_model.dart';

import 'package:flutter_tdd/core/theme/motion.dart';

part 'profile.dart';
part 'profile_controller.dart';