import 'package:flutter_tdd/core/helpers/di.dart';
import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/real_states/data/data_sources/real_states_data_sources.dart';
import 'package:flutter_tdd/features/real_states/data/models/real_state_model/real_state_model.dart';
import 'package:flutter_tdd/features/real_states/domain/entities/get_real_e_states_params.dart';
import 'package:flutter_tdd/features/real_states/domain/entities/get_real_state_by_id.dart';
import 'package:flutter_tdd/features/real_states/domain/entities/real_state_params.dart';
import 'package:flutter_tdd/features/real_states/domain/repository/real_states_repositrory.dart';
import 'package:injectable/injectable.dart';
@Injectable(as: RealStateRepository)
class ImplRealStateRepository extends RealStateRepository {
  @override
  Future<MyResult<bool>> addRealState(RealStateParams params)async {
    return getIt<RealStatesDataSources>().addRealState(params);
  }

  @override
  Future<MyResult<bool>> removeRealState(String param)async {
    return getIt<RealStatesDataSources>().removeRealState(param);
  }

  @override
  Future<MyResult<List<RealStateModel>>> getRealStates(GetRealEStateParams params) {
    return getIt<RealStatesDataSources>().getRealStates(params);
  }

  @override
  Future<MyResult<bool>> removeRealStateImage(String param)async {
    return getIt<RealStatesDataSources>().removeRealStateImage(param);
  }

  @override
  Future<MyResult<bool>> editRealState(RealStateParams params)async {
    return getIt<RealStatesDataSources>().editRealState(params);
  }

  @override
  Future<MyResult<RealStateModel>> getRealStateById(GetRealStateById params)async {
    return getIt<RealStatesDataSources>().getRealStateById(params);
  }
  @override
  Future<MyResult<List<RealStateModel>>> getMyRealEstates(GetRealEStateParams params)async {
    return getIt<RealStatesDataSources>().getMyRealEstates(params);
  }


}