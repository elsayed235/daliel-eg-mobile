import 'package:flutter_tdd/features/places/presenation/pages/fav_places/fav_profile_imports.dart';


import 'package:flutter/rendering.dart' show ScrollDirection;
import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tdd/core/bloc/base_bloc/base_bloc.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/helpers/deep_link_service.dart';
import 'package:flutter_tdd/core/helpers/utilities.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/features/home/presentation/pages/home/tabs/main_screen/main_screen_imports.dart';
import 'package:flutter_tdd/features/home/presentation/pages/home/tabs/offers/offers_imports.dart';
import 'package:flutter_tdd/features/home/presentation/pages/home/widgets/home_w_imports.dart';
import 'package:flutter_tdd/features/home/presentation/widgets/update_app_dialog.dart';
import 'package:flutter_tdd/features/notifications/presentation/pages/notifications/notifications_imports.dart';
import 'package:flutter_tdd/features/profile/presentation/pages/profile/profile_imports.dart';
import 'package:flutter_tdd/features/real_states/presentation/pages/real_states/real_states_imports.dart';
import 'package:flutter_tdd/res.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:new_version_plus/new_version_plus.dart';


import 'package:flutter_tdd/core/widgets/motion/fade_indexed_stack.dart';

part 'home.dart';
part 'home_controller.dart';