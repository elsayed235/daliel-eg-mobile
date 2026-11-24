import 'package:avatar_glow/avatar_glow.dart';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_tdd/core/bloc/device_cubit/device_cubit.dart';
import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/helpers/utilities.dart';
import 'package:flutter_tdd/core/localization/translate.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';
import 'package:flutter_tdd/core/theme/text/app_text_style.dart';
import 'package:flutter_tdd/core/widgets/CachedImage.dart';
import 'package:flutter_tdd/features/home/data/models/place_model/place_model.dart';
import 'package:flutter_tdd/features/places/presenation/pages/places_details/place_details_imports.dart';
import 'package:flutter_tdd/res.dart';
import 'package:map/map.dart' as IMap;
import 'package:latlng/latlng.dart';
import 'package:map/map.dart';


part 'build_details_card.dart';
part 'build_business_hours.dart';
part 'build_business_hours_header.dart';
part 'build_day_card.dart';
part 'social_item_widget.dart';

part 'image_map_view.dart';