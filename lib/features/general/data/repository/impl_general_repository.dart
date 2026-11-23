import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/general/data/data_sources/general_data_sources.dart';
import 'package:flutter_tdd/features/general/data/models/about_us_model/about_us_model.dart';
import 'package:flutter_tdd/features/general/domain/repository/general_repository.dart';
import 'package:injectable/injectable.dart';
@Injectable(as: GeneralRepository)
class ImplGeneralRepository extends GeneralRepository{
  @override
  Future<MyResult<AboutUsModel>> getAboutUs(String param)async {
    return await getIt<GeneralDataSources>().getAboutUs(param);
  }

}