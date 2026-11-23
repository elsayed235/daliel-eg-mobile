import 'package:flutter_tdd/core/models/domain_model/base_domain_model.dart';

class Notify extends BaseDomainModel {
  final String id;
  final String type;
  final String title;
  final String body;
  final String createdAt;
  final NotifyData notifyData;

  Notify({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.createdAt,
    required this.notifyData,
  });
}

class NotifyData extends BaseDomainModel {
  final String type;
  final int? tripId;
  final int? driverId;
  final int? ticketId;

  NotifyData({
    required this.type,
    this.tripId,
    this.driverId,
    this.ticketId,
  });
}
