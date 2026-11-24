import 'package:flutter_tdd/core/widgets/sections/empty_state_view.dart';
import 'package:auto_route/annotations.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/requester/consumer/requester_consumer.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/shimmers/base_shimmer_widget.dart';
import 'package:flutter_tdd/core/widgets/shimmers/text_shimmer.dart';
import 'package:flutter_tdd/features/home/data/models/cat_model/cat_model.dart';
import 'package:flutter_tdd/features/home/domain/requesters/get_cats_requester.dart';
import 'package:flutter_tdd/features/home/presentation/widgets/cat_item_widget.dart';

import 'package:flutter_tdd/core/widgets/sections/section_error_view.dart';

part 'all_cats.dart';
part 'all_cats_controller.dart';