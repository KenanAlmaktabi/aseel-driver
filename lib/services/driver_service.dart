import 'dart:convert';
import '../config/driver_info.dart';
import '../config/server_config.dart';
import '../models/driver/driver_model.dart';
import 'package:http/http.dart' as http;
import '../reusable-widgets/snackbar/snackbar_utils.dart';

class DriverService {
  var message = '';
  Future<Driver?> getDriverProfile(String token) async {
  var url = Uri.parse('${ServerConfig.baseURL}${ServerConfig.getProfile}');
  try {
    var response = await http.get(url, headers: {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
    });

    print('Status Code: ${response.statusCode}');
    print('Response Body: ${response.body}');

    var jsonResponse = jsonDecode(response.body);

    if (response.statusCode == 200) {
      if (jsonResponse['status'] == 1) {
        return Driver.fromJson(jsonResponse['data']);
      } else {
        message = jsonResponse['message'] ?? 'خطأ غير معروف';
        return null;
      }
    } else {
      message = jsonResponse['message'] ?? 'حدث خطأ بالخادم: ${response.statusCode}';
      return null;
    }
  } catch (e) {
    message = 'خطأ بالشبكة : $e';
    return null;
  }
}

  Future<Driver?> updateDriverProfile(Driver newDriver) async {
    var url = Uri.parse('${ServerConfig.baseURL}${ServerConfig.editProfile}');
    try {
      final response = await http.post(url,headers: {
        'Authorization': 'Bearer ${DriverInfo.token}',
        'Content-Type': 'application/json',
      },
        body: jsonEncode({
          'name': newDriver.name,
          'email': newDriver.email,
          'phone': newDriver.phone,
        }),
      );
      final jsonResponse = jsonDecode(response.body);
      print('resuult 1 ${response.body}');
      if (response.statusCode == 202) {
        final jsonResponse = jsonDecode(response.body);
        if (jsonResponse['status'] == 1) {
          Driver driver = newDriver;
          print(driver.name);
          print(driver.email);
          print(driver.phone);
          return driver;
        } else {
          throw Exception(jsonResponse['message'] ?? 'فشل في تعديل الملف الشخصي');
        }
      } else {
        print("error 11 : $jsonResponse");
        throw Exception('حدث خطأ بالخادم : ${jsonResponse['message']}');
      }
    } catch (e) {
      print("error 111 : ${e.toString()}");
      SnackBarUtils.showError('حدث خطأ ما ', e.toString());
      return null;
    }
  }

  Future<bool> updatePassword(String newPass,String oldPass) async {
    var url = Uri.parse('${ServerConfig.baseURL}${ServerConfig.editPassword}');
    try {
      final response = await http.post(url,headers: {
        'Authorization': 'Bearer ${DriverInfo.token}',
        'Content-Type': 'application/json',
      },
        body: jsonEncode({
          'old_password': oldPass,
          'password': newPass,
          'password_confirmation': newPass,
        }),
      );
      final jsonResponse = jsonDecode(response.body);
      print('resuult 2 ${response.body}');

      print('statuscode ${response.statusCode}');
      if (response.statusCode == 202) {
        final jsonResponse = jsonDecode(response.body);
        print('status ${jsonResponse['status']}');
        if (jsonResponse['status'] == 1) {
          return true;
        } else {
          throw Exception(jsonResponse['message'] ?? 'فشل في تعديل كلمة المرور');
        }
      } else {
        print("error 22 : $jsonResponse");

        throw Exception('حدث خطأ بالخادم : ${jsonResponse['message']}');
      }
    } catch (e) {
      print("error 222 : ${e.toString()}");
      SnackBarUtils.showError('حدث خطأ ما ', e.toString());
      return false;
    }
  }
}