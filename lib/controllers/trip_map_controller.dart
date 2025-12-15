import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/trip/trip_model.dart';

class TripMapController extends GetxController {
  final int tripId;
  final List<TripOrder> orders;

  TripMapController({required this.tripId, required this.orders});

  late GoogleMapController mapController;
  Location location = Location();
  Rx<LatLng?> currentLocation = Rx<LatLng?>(null);
  RxSet<Marker> markers = <Marker>{}.obs;
  RxSet<Polyline> polylines = <Polyline>{}.obs;
  RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    print('عدد الطلبات: ${orders.length}');
    _initMap().then((_) => update());
  }

  Future<void> _initMap() async {
    try {
      isLoading.value = true;
      update();

      bool serviceEnabled = await location.serviceEnabled();
      if (!serviceEnabled) {
        serviceEnabled = await location.requestService();
        if (!serviceEnabled) throw Exception('خدمة الموقع معطلة');
      }

      PermissionStatus permissionGranted = await location.hasPermission();
      if (permissionGranted == PermissionStatus.denied) {
        permissionGranted = await location.requestPermission();
        if (permissionGranted != PermissionStatus.granted) {
          throw Exception('تم رفض إذن الوصول إلى الموقع');
        }
      }

      final locationData = await location.getLocation().timeout(
        const Duration(minutes: 5),
        onTimeout: () => throw Exception('انتهى وقت انتظار الحصول على الموقع'),
      );

      currentLocation.value = LatLng(locationData.latitude!, locationData.longitude!);
      update();

      await _addMarkers();

    } catch (e) {
      Get.snackbar('خطأ', 'فشل في تهيئة الخريطة: ${e.toString()}');
    } finally {
      isLoading.value = false;
      update();
    }
  }

  Future<void> _addMarkers() async {
    markers.clear();
    for (var order in orders) {
      print("--------------------------------");
      print('طلب #${order.orderId} - المتجر: ${order.store.name}');
      print('خط العرض: ${order.store.lat}, خط الطول: ${order.store.lng}');
      print("--------------------------------");
      markers.add(
        Marker(
          markerId: MarkerId('store_${order.store.id}_order_${order.orderId}'),
          position: LatLng(
            double.parse(order.store.lat),
            double.parse(order.store.lng),
          ),
          infoWindow: InfoWindow(
            title: order.store.name,
            snippet: 'طلب #${order.orderId}',
          ),
        ),
      );
    }
    update();
    print("--------------------------------");
    print('عدد العلامات: ${markers.length}');
    print("--------------------------------");
  }

  Future<void> calculateShortestRoute() async {
    try {
      isLoading.value = true;
      polylines.clear();
      update();

      if (currentLocation.value == null || markers.isEmpty) {
        throw Exception('لا يوجد موقع أو علامات متاحة');
      }

      List<LatLng> allPoints = [currentLocation.value!];
      allPoints.addAll(markers.map((m) => m.position).toList());

      for (int i = 0; i < allPoints.length - 1; i++) {
        final route = await _getRouteBetweenPoints(
          allPoints[i],
          allPoints[i + 1],
        ).timeout(
          const Duration(minutes: 5),
          onTimeout: () => throw Exception('انتهى وقت حساب المسار'),
        );

        if (route.isNotEmpty) {
          polylines.add(
            Polyline(
              polylineId: PolylineId('route_$i'),
              color: Colors.blue,
              width: 4,
              points: route,
            ),
          );
          update();
        }
      }
    } catch (e) {
      Get.snackbar(
        'خطأ في المسار',
        'فشل في حساب المسار: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 5),
      );
    } finally {
      isLoading.value = false;
      update();
    }
  }

  Future<List<LatLng>> _getRouteBetweenPoints(LatLng origin, LatLng destination) async {
    const apiKey = 'AIzaSyBZvoWYwyeOmhAjoX5xuXcas6RIL79dbJQ';
    final url = Uri.parse(
      'https://maps.googleapis.com/maps/api/directions/json?'
          'origin=${origin.latitude},${origin.longitude}&'
          'destination=${destination.latitude},${destination.longitude}&'
          'key=$apiKey',
    );

    final response = await http.get(url);
    final json = jsonDecode(response.body);

    if (json['status'] == 'OK') {
      final points = json['routes'][0]['overview_polyline']['points'];
      return _decodePolyline(points);
    } else {
      throw Exception('فشل في الحصول على الاتجاهات: ${json['status']}');
    }
  }

  List<LatLng> _decodePolyline(String encoded) {
    List<LatLng> points = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lng += dlng;

      points.add(LatLng(lat / 1E5, lng / 1E5));
    }
    return points;
  }
}