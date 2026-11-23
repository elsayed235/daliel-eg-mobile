// ignore_for_file: always_declare_return_types

import 'dart:math' as math;

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'current_loc_state.dart';

class CurrentLocCubit extends Cubit<CurrentLocState> {
  CurrentLocCubit() : super(CurrentLocInitial());

  static const String _kLat = 'last_known_lat';
  static const String _kLng = 'last_known_lng';

  /// Fallback city centre (New Damietta) used until we know the user's
  /// position. Previously the app sent lat=0/lng=0 (the Atlantic ocean),
  /// which produced meaningless distances and "nearby" results.
  static const double defaultLat = 31.4175;
  static const double defaultLng = 31.8144;

  bool get hasRealLocation => state is CurrentLocUpdateState;

  /// Coordinates are rounded to ~100m. The API URLs contain lat/lng, so raw
  /// GPS jitter changed the cache key on every launch and the HTTP cache
  /// almost never hit. Rounding keeps cache keys stable.
  onUpdateLocation({required double lat, required double lng}) {
    if (lat == 0 && lng == 0) return;
    emit(CurrentLocUpdateState(lat: _round(lat), lng: _round(lng)));
    _persist(lat, lng);
  }

  /// Restores the last known position so the first home requests already use
  /// a real location (and hit the cache) without waiting for GPS.
  Future<void> restoreLastKnown() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final lat = prefs.getDouble(_kLat);
      final lng = prefs.getDouble(_kLng);
      if (lat != null && lng != null && state is! CurrentLocUpdateState) {
        emit(CurrentLocUpdateState(lat: _round(lat), lng: _round(lng)));
      }
    } catch (_) {}
  }

  Future<void> _persist(double lat, double lng) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setDouble(_kLat, lat);
      await prefs.setDouble(_kLng, lng);
    } catch (_) {}
  }

  static double _round(double v) => (v * 1000).roundToDouble() / 1000;

  /// Approximate distance in km between two states (equirectangular).
  static double distanceKm(CurrentLocState a, CurrentLocState b) {
    const r = 6371.0;
    final x = (b.lng - a.lng) * (math.pi / 180) * math.cos(((a.lat + b.lat) / 2) * (math.pi / 180));
    final y = (b.lat - a.lat) * (math.pi / 180);
    return math.sqrt(x * x + y * y) * r;
  }
}
