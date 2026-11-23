import 'dart:io';

import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/adabtive_picker.dart';
import 'package:flutter_tdd/core/widgets/default_app_bar.dart';
import 'package:flutter_tdd/features/home/data/models/offer_model/offer_model.dart';
import 'package:flutter_tdd/features/places/domain/entities/add_place_offer.dart';
import 'package:flutter_tdd/features/places/domain/repository/places_repositories.dart';
import 'package:intl/intl.dart';

import '../../../../../core/helpers/utilities.dart';
import 'widgets/add_offer_w_imports.dart';

part 'add_offer.dart';
part 'add_offer_controller.dart';