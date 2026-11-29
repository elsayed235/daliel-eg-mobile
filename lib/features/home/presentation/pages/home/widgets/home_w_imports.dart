import 'dart:io';
import 'dart:ui' show ImageFilter;
import 'package:flutter_tdd/core/widgets/app_icon.dart';

import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/helpers/utilities.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';

import 'package:flutter_tdd/features/home/presentation/pages/home/home_imports.dart';
import 'package:flutter_tdd/res.dart';

import '../../../../../../core/routes/router_imports.gr.dart';

part  'home_persistent_widget.dart';

part 'tab_icon.dart';

part 'add_location_button.dart';