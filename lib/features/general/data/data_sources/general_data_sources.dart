import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/general/data/models/about_us_model/about_us_model.dart';

abstract class GeneralDataSources {
  Future<MyResult<AboutUsModel>> getAboutUs(String param) ;
}