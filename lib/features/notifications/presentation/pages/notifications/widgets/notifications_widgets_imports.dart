import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/shimmers/base_shimmer_widget.dart';
import 'package:flutter_tdd/core/widgets/shimmers/circle_shimmer.dart';
import 'package:flutter_tdd/core/widgets/shimmers/text_shimmer.dart';
import 'package:flutter_tdd/features/notifications/data/models/notify_model/notify_model.dart';
import 'package:flutter_tdd/core/helpers/relative_date.dart';
import 'package:flutter_tdd/features/notifications/domain/models/notify.dart';
import 'package:flutter_tdd/features/notifications/presentation/pages/notifications/notifications_imports.dart';
import 'package:flutter_tdd/res.dart';

part 'loading_notifications_widget.dart';

part 'notifications_item.dart';
part 'notifications_empty_widget.dart';
