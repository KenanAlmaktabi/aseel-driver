import 'package:get/get.dart';
import 'package:aseel_driver/config/driver_info.dart';
import 'package:aseel_driver/services/TripService.dart';
import '../models/trip/trip_model.dart';
import '../utils/error_handler.dart';

class TripController extends GetxController {
  var trips = <Trip>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  final TripService _tripService = TripService();

  @override
  void onInit() {
    fetchTrips();
    super.onInit();
  }

  Future<void> fetchTrips() async {
    try {
      isLoading(true);
      errorMessage('');
      var tripsList = await _tripService.getTrips();

      if (tripsList != null) {
        trips.assignAll(tripsList);
      } else {
        errorMessage('حدث خطأ في تحميل الرحلات !');
      }
    }catch(error, stackTrace) {
      ErrorHandler.showError(error, stackTrace);
    } finally {
      isLoading(false);
    }
  }
}