// ignore_for_file: always_declare_return_types

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'current_loc_state.dart';

class CurrentLocCubit extends Cubit<CurrentLocState> {
  CurrentLocCubit() : super(CurrentLocInitial());

  onUpdateLocation({required double lat, required double lng}) {
    emit(CurrentLocUpdateState(lat: lat, lng: lng));
  }
}
