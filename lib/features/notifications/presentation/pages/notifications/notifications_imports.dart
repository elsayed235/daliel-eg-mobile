import 'dart:async';
import 'package:flutter_tdd/core/widgets/app_icon.dart';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/constants/dimens.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/requester/consumer/requester_consumer.dart';
import 'package:flutter_tdd/core/requester/state/requester_state.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/widgets/default_app_bar.dart';
import 'package:flutter_tdd/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:flutter_tdd/features/notifications/data/models/notify_model/notify_model.dart';
import 'package:flutter_tdd/features/notifications/domain/models/notify.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/features/notifications/domain/repository/notifications_repository.dart';
import 'package:flutter_tdd/features/notifications/domain/requesters/get_list_comments.dart';
import 'package:flutter_tdd/features/notifications/presentation/manager/notification_cubit/notification_cubit.dart';
import 'package:flutter_tdd/features/notifications/presentation/pages/notifications/widgets/notifications_widgets_imports.dart';
import 'package:flutter_tdd/features/places/presenation/pages/my_places/widgets/my_places_w_imports.dart';

import '../../../../../core/theme/text/app_text_style.dart';

import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/widgets/sections/empty_state_view.dart';
import 'package:flutter_tdd/core/widgets/sections/section_error_view.dart';

part 'notifications.dart';

part 'notifications_controller.dart';
