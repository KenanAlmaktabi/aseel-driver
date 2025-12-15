import 'package:aseel_driver/reusable-widgets/snackbar/snackbar_utils.dart';
import 'package:aseel_driver/services/auth_service.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  var isObscureFirst = true.obs;
  var isLoading = false.obs;
  String email ='';
  String password = '';
  String message = '';
  var loginStatus = false;
  AuthService authService = AuthService();

  void toggleFirstPass(passFirst){
    isObscureFirst.value = !passFirst;
  }

  Future<void> login() async {
    isLoading(true);
    try {
      loginStatus = await authService.signInApi(email, password);
      message = authService.message;
      if (message is List) {
        String temp = '';
        for (var s in message as List) {
          temp += '$s\n';
        }
        message = temp;
      }
      if(loginStatus){
        SnackBarUtils.showSuccess(" تم تسجيل الدخول بنجاح", "$message");
      }else{
        SnackBarUtils.showError(" حدث خطأ ما", " $message \n بيانات غير صالحة");
      }

    }on Exception catch (_, e){
      SnackBarUtils.showError(" حدث خطأ ما", "$message ${e.toString()}");
    }finally{
      isLoading(false);
    }
  }

}