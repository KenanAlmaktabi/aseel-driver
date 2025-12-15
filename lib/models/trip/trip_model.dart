import 'package:json_annotation/json_annotation.dart';
@JsonSerializable(checked: true)
class Trip {
  final int? id;
  final int? tripId;
  final int? adminId;
  final int? carId;
  final int? splitOrdersCount;
  final int? ordersCount;
  final String? startedAt;
  final String? endedAt;
  final List<TripOrder>? orders;

  Trip({
    this.id,
    this.tripId,
    this.adminId,
    this.carId,
    this.splitOrdersCount,
    this.ordersCount,
    this.startedAt,
    this.endedAt,
    this.orders,
  });

  factory Trip.fromJson(Map<String, dynamic> json) {
    return Trip(
      id: json['id'],
      tripId: json['trip_id'],
      adminId: json['admin_id'],
      carId: json['car_id'],
      splitOrdersCount: json['split_orders_count'],
      ordersCount: json['orders_count'],
      startedAt: json['started_at'],
      endedAt: json['ended_at'],
      orders: json['orders'] != null
          ? (json['orders'] as List)
          .map((orderJson) => TripOrder.fromJson(orderJson))
          .toList()
          : null,
    );
  }
}

class TripOrder {
  final int orderId;
  final TripStore store;
  final List<TripSplit> splits;

  TripOrder({
    required this.orderId,
    required this.store,
    required this.splits,
  });

  factory TripOrder.fromJson(Map<String, dynamic> json) {
    return TripOrder(
      orderId: json['order_id'],
      store: TripStore.fromJson(json['store']),
      splits: (json['splits'] as List)
          .map((splitJson) => TripSplit.fromJson(splitJson))
          .toList(),
    );
  }
}

class TripStore {
  final int id;
  final String name;
  final String lat;
  final String lng;

  TripStore({
    required this.id,
    required this.name,
    required this.lat,
    required this.lng,
  });

  factory TripStore.fromJson(Map<String, dynamic> json) {
    return TripStore(
      id: json['id'],
      name: json['name'],
      lat: json['lat'],
      lng: json['lng']
    );
  }
}

class TripSplit {
  final int splitId;
  final int statusId;
  final bool isSplit;
  final double totalVolume;
  final String createdAt;

  TripSplit({
    required this.splitId,
    required this.statusId,
    required this.isSplit,
    required this.totalVolume,
    required this.createdAt,
  });

  factory TripSplit.fromJson(Map<String, dynamic> json) {
    return TripSplit(
      splitId: json['split_id'],
      statusId: json['status_id'],
      isSplit: json['is_split'],
      totalVolume: double.parse(json['total_volume'].toString()),
      createdAt: json['created_at'],
    );
  }
}