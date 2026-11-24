import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:auto_route/annotations.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/helpers/utilities.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/requester/consumer/requester_consumer.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/features/home/data/data_sources/home_remote_data_source.dart';
import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
import 'package:flutter_tdd/features/home/domain/entities/add_to_fav_params.dart';
import 'package:flutter_tdd/features/places/domain/entities/get_fav_places.dart';
import 'package:flutter_tdd/features/places/domain/requesters/get_fav_requester.dart';
import 'package:flutter_tdd/features/places/presenation/widgets/place_item_shimmer.dart';
import 'package:flutter_tdd/features/places/presenation/widgets/place_item_widget.dart';
import 'package:flutter_tdd/res.dart';

import '../../../../../core/helpers/di.dart';

import 'package:flutter/services.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/widgets/sections/empty_state_view.dart';
import 'package:flutter_tdd/core/widgets/sections/section_error_view.dart';

part 'fav_places.dart';
part 'fav_places_controller.dart';