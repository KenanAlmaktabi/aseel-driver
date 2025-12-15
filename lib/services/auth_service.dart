import 'dart:convert';
import 'package:aseel_driver/config/driver_info.dart';
import 'package:aseel_driver/config/server_config.dart';
import 'package:http/http.dart' as http;

class AuthService {
  var url = Uri.parse(ServerConfig.baseURL + ServerConfig.loginEndPoint);
  var message = '';
  var token ;

  Future<bool> signInApi (var email , var password ) async{
    var response = await http.post(url,
        body: {
          'email':email,
          'password':password
        }
    );
    print(response.statusCode);
    print(response.body);
    if(response.statusCode == 200){
      var jsonResponse = jsonDecode(response.body);
      if(jsonResponse['data']['user']['roles'][0]['name'] == 'driver'){
        message = ' مرحباً ${jsonResponse['data']['user']['name']}';
        token=jsonResponse['data']['token'];
        DriverInfo.token = token;
        DriverInfo.id = jsonResponse['data']['user']['id'];
        return true;
      } else{
        message = 'معلومات الحساب التي قمت بإدخالها ليست لسائق !!';
        return false;
      }
    }
    else if (response.statusCode == 401){
      var jsonResponse = jsonDecode(response.body);
      message = 'غير مصرح به!!';
      return false;
    }
    else{
      message = 'خطأ بالخادم!!';
      return false;
    }
  }
}