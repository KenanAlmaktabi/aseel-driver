import 'dart:convert';
import 'package:aseel_driver/reusable-widgets/snackbar/snackbar_utils.dart';
import 'package:http/http.dart' as http;
import '../config/driver_info.dart';
import '../config/server_config.dart';
import '../models/trip/trip_model.dart';

class TripService{
  Future<List<Trip>?> getTrips() async {
    try {
      final url = Uri.parse(ServerConfig.baseURL + ServerConfig.getTripsEndPoint);
      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer ${DriverInfo.token}',
        },
      );

      final jsonResponse = jsonDecode(response.body);
      if (response.statusCode == 200) {
        if (jsonResponse['status'] == 1) {
          List<Trip> trips = [];
          for (var tripData in jsonResponse['data']) {
            trips.add(Trip.fromJson(tripData));
          }
          return trips;
        } else {
          throw Exception(jsonResponse['message'] ?? 'فشل في جلب الرحلات');
        }
      } else {
        throw Exception('حدث خطأ بالخادم: ${jsonResponse['message']}');
      }
    } catch (e) {
      SnackBarUtils.showError('حدث خطأ ما ', e.toString());
      return null;
    }
  }

  Future<bool> createTrip(var selectedOrders) async {
    try {

      final url = Uri.parse(ServerConfig.baseURL + ServerConfig.createTripEndPoint);
      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer ${DriverInfo.token}',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'split_orders': selectedOrders.map(int.parse).toList(),
        }),
      );
      final jsonResponse = jsonDecode(response.body);
      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        if (jsonResponse['status'] == 1) {
          return true;
        } else {
          throw Exception(jsonResponse['message'] ?? 'فشل في إنشاء الرحلة');
        }
      } else {
        throw Exception('حدث خطأ بالخادم : ${jsonResponse['message']}');
      }
    } catch (e) {
      SnackBarUtils.showError('حدث خطأ ما ', e.toString());
      return false;
    }
  }

  Future<Trip?> getTripDetails(int tripId) async {
    try {
      final url = Uri.parse('${ServerConfig.baseURL}${ServerConfig.getTripsEndPoint}/$tripId');
      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer ${DriverInfo.token}',
        },
      );

      final jsonResponse = jsonDecode(response.body);
      if (response.statusCode == 200) {
        if (jsonResponse['status'] == 1) {
          return Trip.fromJson(jsonResponse['data']);
        } else {
          throw Exception(jsonResponse['message'] ?? 'فشل في جلب تفاصيل الرحلة');
        }
      } else {
        throw Exception('حدث خطأ بالخادم : ${jsonResponse['message']}');
      }
    } catch (e) {
      SnackBarUtils.showError('حدث خطأ ما ', e.toString());
      return null;
    }
  }
}