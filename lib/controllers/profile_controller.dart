import 'package:aseel_driver/config/driver_info.dart';
import 'package:get/get.dart';
import '../models/driver/driver_model.dart';
import '../services/driver_service.dart';
import '../utils/error_handler.dart';

class ProfileController extends GetxController {
  final DriverService _driverService = DriverService();
  var driver = Rxn<Driver>();
  var isLoading = false.obs;
  var isUpdating = false.obs;
  var isUpdatingPassword = false.obs;

  var token =  DriverInfo.token;



  @override
  void onInit() {
    fetchDriverProfile();
    super.onInit();
  }

  Future<void> fetchDriverProfile() async {
    isLoading(true);
    try {
      driver.value = await _driverService.getDriverProfile(token);
      print('------------');
      print(driver.value);
      print('------------');
    }catch(error, stackTrace) {
      ErrorHandler.showError(error, stackTrace);
    } finally {
      isLoading(false);
    }
  }

  Future<bool> updateProfile(String name, String email, String phone) async {
    isUpdating(true);
    try {
      final updatedDriver = Driver(
        name: name,
        email: email,
        phone: phone,
      );

      final result = await _driverService.updateDriverProfile(updatedDriver);
      if (result != null) {
        driver.value = result;
        return true;
      }
      return false;
    }on Exception catch (_, e){
      print('error 1 ${e.toString()}');
      return false;
    }
    finally {
      isUpdating(false);
    }
  }

  Future<bool> updatePassword(String oldPassword, String newPassword) async {
    isUpdatingPassword(true);
    try {
      final success = await _driverService.updatePassword(newPassword, oldPassword);
      return success;
    }on Exception catch (_, e){
      print('error 2 ${e.toString()}');
      return false;
    }
    finally {
      isUpdatingPassword(false);
    }
  }
}