// ignore_for_file: prefer_const_constructors_in_immutables, use_super_parameters

part of 'current_loc_cubit.dart';

abstract class CurrentLocState extends Equatable {
  final double lat;
  final double lng;
  const CurrentLocState({required this.lat, required this.lng});
}

class CurrentLocInitial extends CurrentLocState {
  CurrentLocInitial()
      : super(lng: CurrentLocCubit.defaultLng, lat: CurrentLocCubit.defaultLat);

  @override
  List<Object> get props => [lat, lng];
}

class CurrentLocUpdateState extends CurrentLocState {
  CurrentLocUpdateState({required double lat, required double lng}) : super(lng: lng, lat: lat);

  @override
  List<Object> get props => [lat, lng];
}
