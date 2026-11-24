import 'package:flutter_tdd/core/helpers/loading_helper.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/constants/dimens.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/errors/base_error.dart';
import 'package:flutter_tdd/core/helpers/app_snack_bar_service.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/utilities.dart';
import 'package:flutter_tdd/core/helpers/validator.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/requester/consumer/requester_consumer.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/CachedImage.dart';
import 'package:flutter_tdd/core/widgets/GenericTextField.dart';
import 'package:flutter_tdd/core/widgets/shimmers/base_shimmer_widget.dart';
import 'package:flutter_tdd/core/widgets/shimmers/text_shimmer.dart';
import 'package:flutter_tdd/core/widgets/sections/pressable_scale.dart';
import 'package:flutter_tdd/core/widgets/motion/ambient_orbs.dart';
import 'package:flutter_tdd/core/widgets/motion/pulse_dot.dart';
import 'package:flutter_tdd/core/widgets/motion/rotating_hint_text.dart';
import 'package:flutter_tdd/core/widgets/sections/section_error_view.dart';
import 'package:flutter_tdd/core/widgets/sections/section_header.dart';
import 'package:flutter_tdd/features/auth/presentation/manager/user_cubit/user_cubit.dart';
import 'package:flutter_tdd/features/home/data/models/offer_model/offer_model.dart';
import 'package:flutter_tdd/features/auth/presentation/manager/current_loc_cubit/current_loc_cubit.dart';
import 'package:flutter_tdd/features/general/domain/entities/location_entity.dart';
import 'package:flutter_tdd/features/general/presentation/pages/location_address/location_cubit/location_cubit.dart';
import 'package:flutter_tdd/features/home/data/models/cat_model/cat_model.dart';
import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
import 'package:flutter_tdd/features/home/presentation/pages/home/home_imports.dart';
import 'package:flutter_tdd/features/home/presentation/pages/home/tabs/main_screen/main_screen_imports.dart';
import 'package:flutter_tdd/features/home/presentation/widgets/cat_item_widget.dart';
import 'package:flutter_tdd/features/home/presentation/widgets/offer_shimmer.dart';
import 'package:flutter_tdd/features/places/presenation/widgets/place_item_shimmer.dart';
import 'package:flutter_tdd/features/places/presenation/widgets/place_item_widget.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/constants/map_style.dart';
import 'package:flutter_tdd/res.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';

import '../../../../../widgets/offer_widget.dart';

part 'map_view_widget.dart';

part 'place_desc_widget.dart';

part 'place_divider_widget.dart';

part 'place_item_image_widget.dart';

part 'place_location_name_widget.dart';

part 'place_visit_btn.dart';

part 'map_marker_widget.dart';

part 'fav_icon_widget.dart';

part 'home_section_widget.dart';

part 'categories_section.dart';

part 'hot_deals_section.dart';

part 'search_fields_widget.dart';

part 'my_custom_marker.dart';

part 'home_header.dart';

part 'add_business_banner.dart';

part 'selected_marker_widget.dart';

part 'buy_and_sell_home_button.dart';
part 'recommended_place_card.dart';
