import 'package:flutter_tdd/core/http/models/result.dart';
import 'package:flutter_tdd/features/real_states/data/models/real_state_model/real_state_model.dart';
import 'package:flutter_tdd/features/real_states/domain/entities/get_real_e_states_params.dart';
import 'package:flutter_tdd/features/real_states/domain/entities/get_real_state_by_id.dart';
import 'package:flutter_tdd/features/real_states/domain/entities/real_state_params.dart';

abstract class RealStatesDataSources {
  Future<MyResult<bool>> addRealState(RealStateParams params);
  Future<MyResult<bool>> editRealState(RealStateParams params);
  Future<MyResult<bool>> removeRealState(String param);
  Future<MyResult<RealStateModel>> getRealStateById(GetRealStateById params);
  Future<MyResult<bool>> removeRealStateImage(String param);
  Future<MyResult<List<RealStateModel>>> getRealStates(GetRealEStateParams params);
  Future<MyResult<List<RealStateModel>>> getMyRealEstates(GetRealEStateParams params);
}