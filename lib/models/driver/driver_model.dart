import 'package:json_annotation/json_annotation.dart';
@JsonSerializable(checked: true)
class Driver {
  final int? id;
  final String name;
  final String email;
  final String phone;
  final String? image;
  final int? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final Car? car;
  final List<Role>? roles;

  Driver({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.image,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.car,
    this.roles,
  });

  factory Driver.fromJson(Map<String, dynamic> json) {
    return Driver(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      image: json['image'],
      status: json['status'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      car: Car.fromJson(json['car']),
      roles: List<Role>.from(json['roles'].map((x) => Role.fromJson(x))),
    );
  }
}

class Car {
  final int id;
  final int adminId;
  final String licensePlate;
  final String name;
  final String image;
  final int status;
  final String weightCapacity;
  final String volumeCapacity;

  Car({
    required this.id,
    required this.adminId,
    required this.licensePlate,
    required this.name,
    required this.image,
    required this.status,
    required this.weightCapacity,
    required this.volumeCapacity,
  });

  factory Car.fromJson(Map<String, dynamic> json) {
    return Car(
      id: json['id'],
      adminId: json['admin_id'],
      licensePlate: json['license_plate'],
      name: json['name'],
      image: json['image'],
      status: json['status'],
      weightCapacity: json['weight_capacity'],
      volumeCapacity: json['volume_capacity'],
    );
  }
}

class Role {
  final int id;
  final String name;

  Role({
    required this.id,
    required this.name,
  });

  factory Role.fromJson(Map<String, dynamic> json) {
    return Role(
      id: json['id'],
      name: json['name'],
    );
  }
}