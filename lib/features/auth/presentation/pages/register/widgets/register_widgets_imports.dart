import 'package:flutter_tdd/features/general/presentation/pages/terms/terms_conditions_page.dart';
import 'package:flutter_tdd/features/auth/presentation/widgets/social_sign_in_section.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/helpers/validator.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/GenericTextField.dart';
import 'package:flutter_tdd/features/auth/presentation/pages/register/register_imports.dart';
import 'package:flutter_tdd/features/auth/presentation/pages/register/widgets/input_header_widget.dart';
import 'package:flutter_tdd/features/profile/presentation/pages/profile/profile_imports.dart';

import 'package:flutter_tdd/core/widgets/sections/auth_header.dart';
import 'package:flutter_tdd/core/widgets/LoadingButton.dart';

part 'build_app_bar.dart';
part 'build_register_form.dart';
part 'build_gender_select.dart';
part 'build_gender_item.dart';
part 'build_register_btn.dart';
