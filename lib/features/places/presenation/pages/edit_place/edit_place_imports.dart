import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart' as cupertino;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/loading_helper.dart';
import 'package:flutter_tdd/core/helpers/utilities.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/widgets/base_form_option/options_requester/base_options_requester.dart';
import 'package:flutter_tdd/core/widgets/base_form_option/options_requester/option_matchers/string_option_matcher.dart';
import 'package:flutter_tdd/features/general/domain/entities/location_entity.dart';
import 'package:flutter_tdd/features/general/presentation/pages/location_address/location_cubit/location_cubit.dart';
import 'package:flutter_tdd/features/home/data/models/cat_model/cat_model.dart';
import 'package:flutter_tdd/features/home/data/models/img_model/img_model.dart';
import 'package:flutter_tdd/features/home/data/models/offer_model/offer_model.dart';
import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
import 'package:flutter_tdd/features/home/domain/entities/sub_cats_params.dart';
import 'package:flutter_tdd/features/home/domain/repositories/home_repository.dart';
import 'package:flutter_tdd/features/home/domain/requesters/get_cats_requester.dart';
import 'package:flutter_tdd/features/places/domain/entities/add_images_params.dart';
import 'package:flutter_tdd/features/places/domain/entities/edit_place_params.dart';
import 'package:flutter_tdd/features/places/domain/repository/places_repositories.dart';
import 'package:flutter_tdd/features/places/presenation/pages/edit_place/widgets/edit_place_w_imports.dart';
import 'package:flutter_tdd/features/profile/presentation/pages/more/widgets/more_w_imports.dart';
import 'package:intl/intl.dart';

import '../../../../general/presentation/pages/location_address/LocationAddressImports.dart';

part 'edit_place.dart';
part 'edit_place_controller.dart';