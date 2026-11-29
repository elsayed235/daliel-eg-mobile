import 'package:flutter_tdd/core/helpers/place_hours.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_tdd/core/bloc/base_bloc/base_bloc_builder.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/share_services.dart';
import 'package:flutter_tdd/core/helpers/utilities.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/CachedImage.dart';
import 'package:flutter_tdd/features/home/data/models/img_model/img_model.dart';
import 'package:flutter_tdd/features/places/domain/models/social_media_model.dart';
import 'package:flutter_tdd/features/places/presenation/pages/places_details/place_details_imports.dart';
import 'package:flutter_tdd/features/places/presenation/pages/places_details/tabs/details/widgets/reviews_w_imports.dart';
import 'package:flutter_tdd/res.dart';

import '../../../../../../../core/constants/gaps.dart';
import '../../../../../../home/data/models/place_model/place_model.dart';

import 'package:flutter/services.dart';
import 'package:flutter_tdd/core/helpers/contact_actions.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/sections/empty_state_view.dart';
import 'package:flutter_tdd/features/places/presenation/widgets/working_hours_widgets.dart';

part 'details.dart';
