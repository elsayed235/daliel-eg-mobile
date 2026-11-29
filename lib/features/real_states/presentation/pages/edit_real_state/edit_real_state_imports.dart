import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'dart:io';
import 'package:flutter_tdd/core/widgets/app_icon.dart';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/loading_helper.dart';
import 'package:flutter_tdd/core/helpers/utilities.dart';
import 'package:flutter_tdd/core/helpers/validator.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/GenericTextField.dart';
import 'package:flutter_tdd/core/widgets/app_button.dart';
import 'package:flutter_tdd/core/widgets/default_app_bar.dart';
import 'package:flutter_tdd/features/general/domain/entities/location_entity.dart';
import 'package:flutter_tdd/features/general/presentation/pages/location_address/LocationAddressImports.dart';
import 'package:flutter_tdd/features/places/presenation/pages/add_place/widgets/add_place_w_imports.dart';
import 'package:flutter_tdd/features/real_states/data/models/image_model/image_model.dart';
import 'package:flutter_tdd/features/real_states/data/models/real_state_model/real_state_model.dart';
import 'package:flutter_tdd/features/real_states/domain/entities/edit_image_model.dart';
import 'package:flutter_tdd/features/real_states/domain/entities/real_state_params.dart';
import 'package:flutter_tdd/features/real_states/domain/repository/real_states_repositrory.dart';
import 'package:flutter_tdd/features/real_states/presentation/pages/edit_real_state/widgets/edit_real_state_w_imports.dart';
import 'package:flutter_tdd/features/real_states/presentation/widgets/real_state_detail_fields.dart';
import 'package:flutter_tdd/features/real_states/presentation/widgets/select_type_widget.dart';

import '../../../../../core/localization/translate.dart';
import '../../../../general/presentation/pages/location_address/location_cubit/location_cubit.dart';

part 'edit_real_state.dart';
part 'edit_real_state_controller.dart';