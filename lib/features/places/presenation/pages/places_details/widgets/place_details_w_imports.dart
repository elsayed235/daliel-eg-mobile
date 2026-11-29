import 'package:flutter_tdd/core/helpers/place_hours.dart';
import 'package:flutter_tdd/core/requester/state/requester_state.dart';
import 'package:flutter_tdd/features/marketplace/data/models/product_details_model/product_details_model.dart';
import 'package:flutter_tdd/features/marketplace/domain/requesters/get_place_products_requester.dart';
import 'package:flutter_tdd/features/places/presenation/pages/places_details/tabs/place_products_tab.dart';


import 'dart:math' as math;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd/features/auth/presentation/manager/current_loc_cubit/current_loc_cubit.dart';
import 'dart:developer';
import 'package:flutter_tdd/core/widgets/app_icon.dart';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/constants/dimens.dart';
import 'package:flutter_tdd/core/constants/gaps.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/utilities.dart';
import 'package:flutter_tdd/core/helpers/validator.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/routes/router_imports.gr.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/CachedImage.dart';
import 'package:flutter_tdd/core/widgets/GenericTextField.dart';
import 'package:flutter_tdd/core/widgets/LoadingButton.dart';
import 'package:flutter_tdd/core/widgets/app_button.dart';
import 'package:flutter_tdd/core/widgets/shimmers/base_shimmer_widget.dart';
import 'package:flutter_tdd/core/widgets/shimmers/text_shimmer.dart';
import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
import 'package:flutter_tdd/features/places/presenation/pages/places_details/tabs/details/details_imports.dart';
import 'package:flutter_tdd/features/places/presenation/pages/places_details/tabs/reviews/reviews_imports.dart';
import 'package:flutter_tdd/features/places/presenation/pages/places_details/tabs/services/services_imports.dart';
import 'package:flutter_tdd/features/places/presenation/widgets/tab_item.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';


import '../../../../../../core/helpers/app_snack_bar_service.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tdd/core/helpers/contact_actions.dart';
import 'package:flutter_tdd/core/theme/themes/app_theme.dart';
import 'package:flutter_tdd/core/widgets/sections/pressable_scale.dart';
import '../../../../../../core/requester/consumer/requester_consumer.dart';
import '../../../../../../res.dart';
import '../place_details_imports.dart';

part 'product_details_widget.dart';
part 'tab_bar_widget.dart';
part 'floating_actions_widget.dart';
part 'navigation_bar_btn.dart';
part 'name_rate_widget.dart';
part 'address_name_widget.dart';
part 'comment_dialog.dart';
part 'time_details.dart';
part 'rate_dialog.dart';
part 'delivery_sheet.dart';
part 'delivery_item.dart';
part 'place_details_loading_w.dart';

part 'place_details_success_state_view.dart';

part 'place_details_header.dart';

part 'place_details_bottom.dart';