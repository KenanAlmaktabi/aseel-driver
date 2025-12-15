import 'package:json_annotation/json_annotation.dart';
@JsonSerializable(checked: true)
class Order {
  final String id;
  final String splitId;
  final String storeName;
  final String regionName;
  final double totalPrice;
  final String orderedAt;
  final bool isForced;
  final bool isSpilt;
  final double volume;
  String status;

  Order({
    required this.id,
    required this.splitId,
    required this.storeName,
    required this.regionName,
    required this.totalPrice,
    required this.orderedAt,
    required this.isForced,
    required this.isSpilt,
    required this.volume,
    this.status = 'Packaging in progress',
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['order_id'].toString(),
      splitId: json['split_id'].toString(),
      storeName: json['store_name'] ?? '',
      regionName: json['region_name'] ?? '',
      totalPrice: double.tryParse(json['total_price'].toString()) ?? 0.0,
      orderedAt: json['ordered_at'] ?? '',
      isForced: json['forced'] ?? false,
      isSpilt: json['spilt'] ?? false,
      volume:double.tryParse( json['volume'].toString()) ?? 0.0,
    );
  }
}