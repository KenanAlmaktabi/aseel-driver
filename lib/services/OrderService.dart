import 'dart:convert';
import 'package:aseel_driver/config/driver_info.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../config/server_config.dart';
import '../models/order/order_model.dart';
import '../models/order/split_order_details_model.dart';

class OrderService {
  var url = Uri.parse(ServerConfig.baseURL + ServerConfig.getOrdersEndPoint);
  var message = '';
  var updateOrderId = 0;

  Future<List<Order>?> getDeliveryOrders(String token) async {
    try {
      var response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      print(response.statusCode);
      print(response.body);

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        if (jsonResponse['status'] == 1) {
          var ordersData = jsonResponse['data'] as List;
          List<Order> orders = [];

          for (var regionData in ordersData) {
            var regionOrders = regionData['orders'] as List;
            orders.addAll(regionOrders.map((orderJson) => Order.fromJson(orderJson)));
          }

          return orders;
        } else {
          message = jsonResponse['message'] ?? 'حدث خطأ غير معروف';
          return null;
        }
      } else if (response.statusCode == 400) {
        var jsonResponse = jsonDecode(response.body);
        message = '_لديك رحلة نشطة بالفعل. \n_قم بإنهائها لتقوم بالاطلاع على بقية الطلبات.';
        return null;}
      else if (response.statusCode == 401) {
        var jsonResponse = jsonDecode(response.body);
        message = jsonResponse['message'] ?? 'غير مصرح به';
        return null;
      } else {
        message = 'حدث خطأ بالخادم: ${response.statusCode}';
        return null;
      }
    } catch (e) {
      message = 'حدث خطأ ما: $e';
      return null;
    }
  }

  Future<SplitOrderDetails?> getSplitOrderDetails(int splitId) async {
    try {
      final url = Uri.parse('${ServerConfig.baseURL}${ServerConfig.getSplitOrderDetailsEndPoint}/$splitId');
      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer ${DriverInfo.token}',
        },
      );

      final jsonResponse = jsonDecode(response.body);
      if (response.statusCode == 200) {
        if (jsonResponse['status'] == 1) {
          return SplitOrderDetails.fromJson(jsonResponse['data']);
        } else {
          throw Exception(jsonResponse['message'] ?? 'فشل في جلب تفاصيل الطلب');
        }
      } else {
        throw Exception('حدث خطأ بالخادم : ${jsonResponse['message']}');
      }
    } catch (e) {
      Get.snackbar('حدث خطأ ما', e.toString());
      return null;
    }
  }

  Future<bool> updateOrderStatus(var splitId) async {
    var urlUpdate = Uri.parse('${ServerConfig.baseURL}${ServerConfig.updateStatusEndPoint}/$splitId/update-status');
    var token = DriverInfo.token;
    try {
      var response = await http.post(urlUpdate,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      print(response.statusCode);
      print(response.body);

      if(response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        message = ' تم تغيير حالة الطلب إلى ( ${jsonResponse['data']['new_status']['name_ar']} ) ';
        return true;
      } else {
        var jsonResponse = jsonDecode(response.body);
        message = jsonResponse['message'] ?? 'فشل التعديل';
        return false;
      }
    } catch (e) {
      message = 'حدث خطأ ما : $e';
      return false;
    }
  }
}