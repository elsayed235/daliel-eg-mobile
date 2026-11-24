import 'package:flutter_tdd/core/widgets/sections/empty_state_view.dart';
import 'dart:developer';
import 'package:flutter_tdd/core/widgets/app_icon.dart';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
import 'package:flutter_tdd/features/home/domain/entities/get_latest_places_params.dart';
import 'package:flutter_tdd/features/home/domain/entities/get_near_by_places_params.dart';
import 'package:flutter_tdd/features/home/domain/entities/get_special_places_params.dart';
import 'package:flutter_tdd/features/home/domain/repositories/home_repository.dart';
import 'package:flutter_tdd/features/places/domain/repository/places_repositories.dart';
import 'package:flutter_tdd/features/places/presenation/pages/all_places/widgets/all_places_widgets_imports.dart';
import 'package:flutter_tdd/features/places/presenation/widgets/place_item_widget.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../../core/localization/translate.dart';
import '../../../../home/presentation/pages/home/tabs/main_screen/main_screen_imports.dart';

part 'all_places.dart';
part 'all_places_controller.dart';