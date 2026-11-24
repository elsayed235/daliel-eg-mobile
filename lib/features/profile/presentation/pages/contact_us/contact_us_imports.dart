import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_tdd/core/bloc/base_bloc/base_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/constants/CustomButtonAnimation.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/validator.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/LoadingButton.dart';
import 'package:flutter_tdd/features/auth/presentation/manager/user_cubit/user_cubit.dart';
import 'package:flutter_tdd/features/places/presenation/widgets/build_app_bar_icon.dart';
import 'package:flutter_tdd/features/profile/data/models/settings_model/settings_model.dart';
import 'package:flutter_tdd/features/profile/domain/entities/contact_us_params.dart';
import 'package:flutter_tdd/features/profile/domain/repository/profile_repository.dart';
import 'package:flutter_tdd/features/profile/presentation/pages/contact_us/widgets/contact_us_imports.dart';
import 'package:flutter_tdd/res.dart';

import '../../../../../core/widgets/GenericTextField.dart';

part 'contact_us_controller.dart';
part 'contact_us.dart';