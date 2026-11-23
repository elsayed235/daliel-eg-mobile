import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:injectable/injectable.dart';

import '../../domain/repositories/ads_repositories.dart';
import '../data_source/ads_data_source.dart';


@Injectable(as: AdsRepositories)
class ImplAdsRepositories extends AdsRepositories {
  var adsDataSource = getIt.get<AdsDataSource>();

}