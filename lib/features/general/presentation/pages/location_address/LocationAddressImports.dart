import 'dart:async';
import 'dart:ui' as ui;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/utilities.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/features/auth/presentation/manager/current_loc_cubit/current_loc_cubit.dart';
import 'package:flutter_tdd/features/general/domain/entities/location_entity.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'location_cubit/location_cubit.dart';
import 'widgets/LocationWidgetsImports.dart';

part 'LocationAddress.dart';
part 'LocationAddressData.dart';
