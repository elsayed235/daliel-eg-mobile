import 'package:flutter_tdd/core/widgets/sections/empty_state_view.dart';
import 'package:auto_route/annotations.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/requester/consumer/requester_consumer.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/default_app_bar.dart';
import 'package:flutter_tdd/features/profile/domain/requesters/get_subscriptions.dart';
import 'package:flutter_tdd/features/profile/presentation/pages/subscriptions/widgets/subscriptions_widgets_imports.dart';
import 'package:flutter_tdd/res.dart';
import 'package:intl/intl.dart';

import '../../../data/models/subscription_model/subscription_model.dart';

part 'subscriptions.dart';
part 'subscriptions_controller.dart';